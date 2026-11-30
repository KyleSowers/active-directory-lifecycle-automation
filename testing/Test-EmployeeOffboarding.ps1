
<#
.SYNOPSIS
    Independently verifies employee offboarding in Active Directory.

.DESCRIPTION
    Compares current Active Directory employee account configurations
    against a previously captured pre-offboarding XML snapshot.

    Verifies that employee accounts are disabled while preserving
    selected identity, organizational, and configuration attributes.

    This script performs read-only Active Directory operations.

.PARAMETER CsvPath
    Path to the employee offboarding CSV file.

.PARAMETER SnapshotPath
    Path to the pre-offboarding configuration XML snapshot.

.EXAMPLE
    .\testing\Test-EmployeeOffboarding.ps1 `
        -CsvPath ".\data\employees-offboarding.csv" `
        -SnapshotPath ".\logs\pre-offboarding-configuration.xml"

.NOTES
    Author: Kyle Sowers
    Version: 1.0.0
    Created: November 29, 2026
    PowerShell Version: 5.1
    Required Module: ActiveDirectory
    Environment: Isolated Active Directory laboratory
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$CsvPath,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$SnapshotPath
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

# ============================================================
# 1. ENVIRONMENT CONFIGURATION
# ============================================================

$DomainName = 'corp.example.test'
$DomainController = 'DC01.corp.example.test'
$DomainDN = 'DC=corp,DC=example,DC=test'
$ChecksPerEmployee = 15

$RequiredColumns = @(
    'EmployeeID'
    'Username'
    'Reason'
)

$RequiredSnapshotProperties = @(
    'EmployeeID'
    'SamAccountName'
    'Enabled'
    'ObjectGUID'
    'SID'
    'DistinguishedName'
    'GivenName'
    'Surname'
    'DisplayName'
    'UserPrincipalName'
    'Department'
    'Title'
    'MemberOf'
    'pwdLastSet'
    'Name'
)

# ============================================================
# 2. ENVIRONMENT VALIDATION
# ============================================================

function Test-VerificationEnvironment {

    Import-Module ActiveDirectory -ErrorAction Stop

    $Domain = Get-ADDomain `
        -Server $DomainController `
        -ErrorAction Stop

    if ($Domain.DNSRoot -ne $DomainName) {
        throw "Unexpected Active Directory domain."
    }

    if ($Domain.DistinguishedName -ne $DomainDN) {
        throw "Unexpected domain distinguished name."
    }

    Write-Host `
        "Active Directory environment validation passed." `
        -ForegroundColor Green
}

# ============================================================
# 3. CSV VALIDATION
# ============================================================

function Import-OffboardingRequests {

    param (
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Offboarding CSV file not found: $Path"
    }

    $Employees = @(Import-Csv -LiteralPath $Path)

    if ($Employees.Count -eq 0) {
        throw "Offboarding CSV contains no employee records."
    }

    $Columns = @(
        $Employees[0].PSObject.Properties.Name
    )

    foreach ($Column in $RequiredColumns) {

        if ($Column -notin $Columns) {
            throw "Required CSV column missing: $Column"
        }
    }

    foreach ($Employee in $Employees) {

        foreach ($Column in $RequiredColumns) {

            if ([string]::IsNullOrWhiteSpace(
                [string]$Employee.$Column
            )) {
                throw "Required employee field missing: $Column"
            }
        }

        if ($Employee.EmployeeID -cnotmatch '^EMP[0-9]{3}$') {
            throw "Invalid employee ID: $($Employee.EmployeeID)"
        }

        if ($Employee.Username -cnotmatch '^[a-z][a-z0-9]{0,19}$') {
            throw "Invalid username: $($Employee.Username)"
        }
    }

    $UniqueEmployeeIDs = @(
        $Employees.EmployeeID | Sort-Object -Unique
    )

    $UniqueUsernames = @(
        $Employees.Username | Sort-Object -Unique
    )

    if ($UniqueEmployeeIDs.Count -ne $Employees.Count) {
        throw "Duplicate employee IDs detected in CSV."
    }

    if ($UniqueUsernames.Count -ne $Employees.Count) {
        throw "Duplicate usernames detected in CSV."
    }

    Write-Host "CSV validation passed." -ForegroundColor Green

    return $Employees
}

# ============================================================
# 4. CONFIGURATION SNAPSHOT VALIDATION
# ============================================================

function Import-ConfigurationSnapshot {

    param (
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Configuration snapshot not found: $Path"
    }

    $Accounts = @(Import-Clixml -LiteralPath $Path)

    if ($Accounts.Count -eq 0) {
        throw "Configuration snapshot contains no accounts."
    }

    foreach ($Account in $Accounts) {

        $Properties = @(
            $Account.PSObject.Properties.Name
        )

        foreach ($Property in $RequiredSnapshotProperties) {

            if ($Property -notin $Properties) {
                throw "Snapshot property missing: $Property"
            }
        }

        if ([string]::IsNullOrWhiteSpace(
            [string]$Account.EmployeeID
        )) {
            throw "Snapshot contains a missing employee ID."
        }

        if ([string]::IsNullOrWhiteSpace(
            [string]$Account.SamAccountName
        )) {
            throw "Snapshot contains a missing username."
        }

        if ($Account.Enabled -ne $true) {
            throw "Snapshot contains an account that was not enabled."
        }

        $AccountGUID = [guid]$Account.ObjectGUID

        if ($AccountGUID -eq [guid]::Empty) {
            throw "Snapshot contains an invalid object GUID."
        }

        if ([string]::IsNullOrWhiteSpace(
            [string]$Account.SID
        )) {
            throw "Snapshot contains a missing security identifier."
        }
    }

    $UniqueEmployeeIDs = @(
        $Accounts.EmployeeID | Sort-Object -Unique
    )

    $UniqueUsernames = @(
        $Accounts.SamAccountName | Sort-Object -Unique
    )

    $UniqueGUIDs = @(
        $Accounts |
            ForEach-Object { [guid]$_.ObjectGUID } |
            Sort-Object -Unique
    )

    if (
        ($UniqueEmployeeIDs.Count -ne $Accounts.Count) -or
        ($UniqueUsernames.Count -ne $Accounts.Count) -or
        ($UniqueGUIDs.Count -ne $Accounts.Count)
    ) {
        throw "Duplicate account identities detected in snapshot."
    }

    Write-Host `
        "Configuration snapshot validation passed." `
        -ForegroundColor Green

    return $Accounts
}

# ============================================================
# 5. EMPLOYEE CONFIGURATION VERIFICATION
# ============================================================

function Test-EmployeeConfiguration {

    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee,

        [Parameter(Mandatory = $true)]
        [PSObject]$Original
    )

    # Retrieve the original AD object using its persistent GUID.
    $Current = Get-ADUser `
        -Identity ([guid]$Original.ObjectGUID) `
        -Server $DomainController `
        -Properties EmployeeID, Department, Title, DisplayName,
            UserPrincipalName, MemberOf, pwdLastSet `
        -ErrorAction Stop

    # Normalize direct group membership ordering.
    $OriginalGroups = @(
        $Original.MemberOf |
            Where-Object { $null -ne $_ } |
            ForEach-Object { [string]$_ } |
            Sort-Object
    )

    $CurrentGroups = @(
        $Current.MemberOf |
            Where-Object { $null -ne $_ } |
            ForEach-Object { [string]$_ } |
            Sort-Object
    )

    # Perform fifteen independent configuration checks.
    $Checks = [ordered]@{

        ObjectGUID = (
            $Current.ObjectGUID -eq [guid]$Original.ObjectGUID
        )

        EmployeeID = (
            ($Current.EmployeeID -ceq $Original.EmployeeID) -and
            ($Current.EmployeeID -ceq $Employee.EmployeeID)
        )

        SamAccountName = (
            ($Current.SamAccountName -ceq $Original.SamAccountName) -and
            ($Current.SamAccountName -ceq $Employee.Username)
        )

        AccountDisabled = (
            $Current.Enabled -eq $false
        )

        DistinguishedName = (
            $Current.DistinguishedName -ceq
                $Original.DistinguishedName
        )

        GivenName = (
            $Current.GivenName -ceq $Original.GivenName
        )

        Surname = (
            $Current.Surname -ceq $Original.Surname
        )

        DisplayName = (
            $Current.DisplayName -ceq $Original.DisplayName
        )

        UserPrincipalName = (
            $Current.UserPrincipalName -ceq
                $Original.UserPrincipalName
        )

        Department = (
            $Current.Department -ceq $Original.Department
        )

        JobTitle = (
            $Current.Title -ceq $Original.Title
        )

        GroupMembership = (
            ($OriginalGroups.Count -eq $CurrentGroups.Count) -and
            (($OriginalGroups -join "`n") -ceq
                ($CurrentGroups -join "`n"))
        )

        PasswordLastSet = (
            $Current.pwdLastSet -eq $Original.pwdLastSet
        )

        AccountName = (
            $Current.Name -ceq $Original.Name
        )

        SecurityIdentifier = (
            [string]$Current.SID -eq [string]$Original.SID
        )
    }

    $FailedChecks = @(
        $Checks.GetEnumerator() |
            Where-Object { $_.Value -ne $true } |
            ForEach-Object { $_.Key }
    )

    $VerificationPassed = ($FailedChecks.Count -eq 0)

    return [PSCustomObject]@{
        EmployeeID = $Employee.EmployeeID
        Username = $Employee.Username
        AccountExists = $true
        Enabled = $Current.Enabled
        PassedChecks = $Checks.Count - $FailedChecks.Count
        TotalChecks = $Checks.Count
        VerificationPassed = $VerificationPassed
        Status = $(if ($VerificationPassed) {
            'Passed'
        } else {
            'Failed'
        })
        FailedChecks = $FailedChecks -join ', '
        Message = $(if ($VerificationPassed) {
            'Account disabled and configuration preserved.'
        } else {
            'One or more configuration checks failed.'
        })
    }
}

# ============================================================
# 6. MAIN VERIFICATION PROCESS
# ============================================================

Write-Host ""
Write-Host "============================================================"
Write-Host "EMPLOYEE OFFBOARDING INDEPENDENT VERIFICATION"
Write-Host "============================================================"
Write-Host ""

Test-VerificationEnvironment

$Employees = @(
    Import-OffboardingRequests -Path $CsvPath
)

$OriginalAccounts = @(
    Import-ConfigurationSnapshot -Path $SnapshotPath
)

# Require the snapshot and CSV to describe the same cohort.
if ($Employees.Count -ne $OriginalAccounts.Count) {
    throw "CSV and configuration snapshot account counts differ."
}

foreach ($Employee in $Employees) {

    $MatchingAccounts = @(
        $OriginalAccounts |
            Where-Object {
                ($_.EmployeeID -ceq $Employee.EmployeeID) -and
                ($_.SamAccountName -ceq $Employee.Username)
            }
    )

    if ($MatchingAccounts.Count -ne 1) {
        throw "Snapshot identity mismatch: $($Employee.Username)"
    }
}

Write-Host `
    "CSV and snapshot identity matching passed." `
    -ForegroundColor Green

Write-Host "Employee requests imported: $($Employees.Count)"
Write-Host "Snapshot accounts imported: $($OriginalAccounts.Count)"
Write-Host ""
Write-Host "Starting independent configuration verification."

$Results = [System.Collections.Generic.List[object]]::new()

foreach ($Employee in $Employees) {

    $Result = $null

    try {

        $Original = $OriginalAccounts |
            Where-Object {
                ($_.EmployeeID -ceq $Employee.EmployeeID) -and
                ($_.SamAccountName -ceq $Employee.Username)
            }

        $Result = Test-EmployeeConfiguration `
            -Employee $Employee `
            -Original $Original

    }
    catch [Microsoft.ActiveDirectory.Management.ADIdentityNotFoundException] {

        $Result = [PSCustomObject]@{
            EmployeeID = $Employee.EmployeeID
            Username = $Employee.Username
            AccountExists = $false
            Enabled = $null
            PassedChecks = 0
            TotalChecks = $ChecksPerEmployee
            VerificationPassed = $false
            Status = 'Failed'
            FailedChecks = 'AccountExistence'
            Message = 'Original Active Directory account not found.'
        }

    }
    catch {

        $Result = [PSCustomObject]@{
            EmployeeID = $Employee.EmployeeID
            Username = $Employee.Username
            AccountExists = $null
            Enabled = $null
            PassedChecks = 0
            TotalChecks = $ChecksPerEmployee
            VerificationPassed = $false
            Status = 'Failed'
            FailedChecks = 'VerificationError'
            Message = $_.Exception.Message
        }

    }
    finally {

        if ($null -ne $Result) {

            $Results.Add($Result)

            if ($Result.VerificationPassed) {

                Write-Host `
                    "[Passed] $($Result.Username) - $($Result.Message)" `
                    -ForegroundColor Green

            } else {

                Write-Host `
                    "[Failed] $($Result.Username) - $($Result.Message)" `
                    -ForegroundColor Red
            }
        }
    }
}

# ============================================================
# 7. VERIFICATION METRICS
# ============================================================

$ExpectedAccounts = $Employees.Count
$VerifiedAccounts = $Results.Count

$PassedAccounts = @(
    $Results |
        Where-Object { $_.VerificationPassed -eq $true }
).Count

$FailedAccounts = $ExpectedAccounts - $PassedAccounts

$ExistingAccounts = @(
    $Results |
        Where-Object { $_.AccountExists -eq $true }
).Count

$MissingAccounts = @(
    $Results |
        Where-Object { $_.AccountExists -eq $false }
).Count

$UnknownAccounts = @(
    $Results |
        Where-Object { $null -eq $_.AccountExists }
).Count

$EnabledAccounts = @(
    $Results |
        Where-Object { $_.Enabled -eq $true }
).Count

$DisabledAccounts = @(
    $Results |
        Where-Object { $_.Enabled -eq $false }
).Count

$TotalConfigurationChecks = (
    $ExpectedAccounts * $ChecksPerEmployee
)

$PassedConfigurationChecks = (
    $Results |
        Measure-Object -Property PassedChecks -Sum
).Sum

$EmployeeAccuracyPercent = [Math]::Round(
    ($PassedAccounts / $ExpectedAccounts) * 100,
    2
)

$ConfigurationAccuracyPercent = [Math]::Round(
    ($PassedConfigurationChecks / $TotalConfigurationChecks) * 100,
    2
)

$OverallStatus = if (
    ($VerifiedAccounts -eq $ExpectedAccounts) -and
    ($PassedAccounts -eq $ExpectedAccounts) -and
    ($PassedConfigurationChecks -eq $TotalConfigurationChecks)
) {
    'Passed'
} else {
    'Failed'
}

# ============================================================
# 8. STRUCTURED VERIFICATION SUMMARY
# ============================================================

$Summary = [PSCustomObject]@{
    ExpectedAccounts = $ExpectedAccounts
    VerifiedAccounts = $VerifiedAccounts
    ExistingAccounts = $ExistingAccounts
    MissingAccounts = $MissingAccounts
    UnknownAccounts = $UnknownAccounts
    EnabledAccounts = $EnabledAccounts
    DisabledAccounts = $DisabledAccounts
    PassedAccounts = $PassedAccounts
    FailedAccounts = $FailedAccounts
    TotalConfigurationChecks = $TotalConfigurationChecks
    PassedConfigurationChecks = $PassedConfigurationChecks
    EmployeeAccuracyPercent = $EmployeeAccuracyPercent
    ConfigurationAccuracyPercent = $ConfigurationAccuracyPercent
    OverallStatus = $OverallStatus
}

# ============================================================
# 9. CONSOLE REPORTING
# ============================================================

Write-Host ""
Write-Host "============================================================"
Write-Host "INDEPENDENT OFFBOARDING VERIFICATION RESULTS"
Write-Host "============================================================"
Write-Host ""

$Results |
    Select-Object EmployeeID, Username, Enabled,
        PassedChecks, TotalChecks, Status, FailedChecks |
    Format-Table -AutoSize |
    Out-Host

Write-Host ""
Write-Host "============================================================"
Write-Host "INDEPENDENT OFFBOARDING VERIFICATION SUMMARY"
Write-Host "============================================================"
Write-Host ""

$Summary |
    Format-List |
    Out-Host

# ============================================================
# 10. RETURN STRUCTURED RESULTS
# ============================================================

return [PSCustomObject]@{
    Summary = $Summary
    Results = $Results.ToArray()
}
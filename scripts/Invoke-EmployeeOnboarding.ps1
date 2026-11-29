<#
.SYNOPSIS
    Automates employee onboarding within Active Directory.

.DESCRIPTION
    Imports employee information from a CSV file, validates required employee attributes, and creates Active Directory user accounts within the appropriate departmental organizational units.

    The script is designed to prevent duplicate account creation, securely handle initial passwords, validate account configuration, handle processing errors, and report execution results.

    This script supports employee onboarding within the simulated corp.example.test Active Directory environment.

.PARAMETER CsvPath
    Specifies the path to the CSV file containing employee onboarding information.

.EXAMPLE
    .\scripts\Invoke-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv"

    Processes employee onboarding requests from the specified CSV file.

.EXAMPLE
    .\scripts\Invoke-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv" -WhatIf

    Previews proposed account creation operations without creating
    Active Directory user accounts.

.EXAMPLE
    .\scripts\Invoke-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv" -Confirm

    Requests confirmation before performing account creation operations.

.NOTES
    Author: Kyle Sowers
    Project: Active Directory Lifecycle Automation
    Version: 1.0.0
    Created: November 29, 2026
    Compatibility: Windows PowerShell 5.1
    Required Module: ActiveDirectory
    Target Domain: corp.example.test
    Environment: Windows Server 2022

    This script is intended for educational and professional
    portfolio purposes within an isolated Active Directory lab.

    All employee information must be fictional.
    Credentials must not be stored in source code or CSV files.


#>

# ============================================================
# Script Parameters and Execution Controls
# ============================================================

[CmdletBinding(
    SupportsShouldProcess = $true,
    ConfirmImpact = 'Medium'
)]
param (
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$CsvPath
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

# ============================================================
# Environment Prerequisites and Configuration
# ============================================================

$DomainName = 'corp.example.test'
$DomainController = 'DC01.corp.example.test'
$DomainDN = 'DC=corp,DC=example,DC=test'

Write-Verbose "Validating Active Directory prerequisites."

try {
    # Verify that the Active Directory module is available.
    if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
        throw "The Active Directory PowerShell module is not installed."
    }

    # Import the Active Directory administration module.
    Import-Module ActiveDirectory -ErrorAction Stop

    # Retrieve the target Active Directory domain.
    $Domain = Get-ADDomain -Server $DomainController -ErrorAction Stop

    # Verify that the script is targeting the correct domain.
    if ($Domain.DNSRoot -ne $DomainName) {
        throw "Unexpected Active Directory domain: $($Domain.DNSRoot)"
    }

    if ($Domain.DistinguishedName -ne $DomainDN) {
        throw "The domain distinguished name does not match the expected configuration."
    }

    Write-Verbose "Active Directory module successfully imported."
    Write-Verbose "Target domain validated: $DomainName"
    Write-Verbose "Target domain controller: $DomainController"
}
catch {
    throw "Environment prerequisite validation failed: $($_.Exception.Message)"
}


# ============================================================
# CSV Import and Input Validation
# ============================================================

$RequiredFields = @(
    'EmployeeID'
    'FirstName'
    'LastName'
    'Username'
    'Department'
    'JobTitle'
)

$ValidDepartments = @(
    'IT'
    'HR'
    'Sales'
)

Write-Verbose "Validating employee CSV file."

try {
    # Verify that the specified CSV file exists.
    if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {
        throw "CSV file not found: $CsvPath"
    }

    # Verify that the file has a CSV extension.
    if ([System.IO.Path]::GetExtension($CsvPath) -ne '.csv') {
        throw "The specified file must have a .csv extension."
    }

    # Import employee records.
    $Employees = @(Import-Csv -LiteralPath $CsvPath -ErrorAction Stop)

    # Verify that the CSV contains employee records.
    if ($Employees.Count -eq 0) {
        throw "The CSV file does not contain any employee records."
    }

    # Verify that all required CSV columns exist.
    $CsvColumns = $Employees[0].PSObject.Properties.Name

    foreach ($Field in $RequiredFields) {
        if ($Field -notin $CsvColumns) {
            throw "Required CSV column is missing: $Field"
        }
    }

    Write-Verbose "CSV file successfully imported."
    Write-Verbose "Employee records imported: $($Employees.Count)"
}
catch {
    throw "CSV validation failed: $($_.Exception.Message)"
}

# Validate individual employee records.
function Test-EmployeeRecord {
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee
    )

    $ValidationErrors = @()

    # Check for missing or whitespace-only required values.
    foreach ($Field in $RequiredFields) {
        if ([string]::IsNullOrWhiteSpace(
            [string]$Employee.$Field
        )) {
            $ValidationErrors += "Required field is missing: $Field"
        }
    }

    # Validate the employee's department.
    if ($Employee.Department -notin $ValidDepartments) {
        $ValidationErrors += "Invalid department: $($Employee.Department)"
    }

    # Validate the employee identifier format.
    if ($Employee.EmployeeID -cnotmatch '^EMP[0-9]{3}$') {
        $ValidationErrors += "Invalid employee ID format."
    }

    # Validate the username against the lab naming standard.
    if ($Employee.Username -cnotmatch '^[a-z][a-z0-9]{0,19}$') {
        $ValidationErrors += "Invalid username format."
    }

    # Return structured validation results.
    return [PSCustomObject]@{
        IsValid = ($ValidationErrors.Count -eq 0)
        Errors  = $ValidationErrors
    }
}


# ============================================================
# Organizational Unit Mapping
# ============================================================

$DepartmentOUMap = @{
    'IT'    = "OU=IT,$DomainDN"
    'HR'    = "OU=HR,$DomainDN"
    'Sales' = "OU=Sales,$DomainDN"
}

Write-Verbose "Validating departmental organizational units."

try {
    # Verify that each required organizational unit exists.
    foreach ($Department in $ValidDepartments) {

        $OUPath = $DepartmentOUMap[$Department]

        if ([string]::IsNullOrWhiteSpace($OUPath)) {
            throw "No organizational unit mapping exists for: $Department"
        }

        $OrganizationalUnit = Get-ADOrganizationalUnit `
            -Identity $OUPath `
            -Server $DomainController `
            -ErrorAction Stop

        Write-Verbose "Validated OU: $($OrganizationalUnit.DistinguishedName)"
    }

    Write-Verbose "All required departmental organizational units validated."
}
catch {
    throw "Organizational unit validation failed: $($_.Exception.Message)"
}


# ============================================================
# Duplicate Account Prevention
# ============================================================

function Get-ExistingEmployeeAccount {
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee
    )

    $Username = $Employee.Username
    $EmployeeID = $Employee.EmployeeID
    $UserPrincipalName = "$Username@$DomainName"

    Write-Verbose "Checking for existing account: $Username"

    # Search Active Directory for matching employee identifiers.
    $ExistingAccounts = @(
        Get-ADUser `
            -Filter {
                SamAccountName -eq $Username -or
                EmployeeID -eq $EmployeeID -or
                UserPrincipalName -eq $UserPrincipalName
            } `
            -Properties EmployeeID, UserPrincipalName `
            -SearchBase $DomainDN `
            -SearchScope Subtree `
            -Server $DomainController `
            -ErrorAction Stop
    )

    # Return the duplicate account validation results.
    return [PSCustomObject]@{
        Exists   = ($ExistingAccounts.Count -gt 0)
        Count    = $ExistingAccounts.Count
        Accounts = $ExistingAccounts
    }
}


# ============================================================
# Employee Account Creation
# ============================================================

function New-EmployeeAccount {
    [CmdletBinding(
        SupportsShouldProcess = $true,
        ConfirmImpact = 'Medium'
    )]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee,

        [Parameter(Mandatory = $true)]
        [SecureString]$InitialPassword
    )

    # Construct the employee's account attributes.
    $DisplayName = "$($Employee.FirstName) $($Employee.LastName)"
    $UserPrincipalName = "$($Employee.Username)@$DomainName"
    $OUPath = $DepartmentOUMap[$Employee.Department]

    # Define Active Directory account creation parameters.
    $UserParameters = @{
        Name                  = $DisplayName
        GivenName             = $Employee.FirstName
        Surname               = $Employee.LastName
        DisplayName           = $DisplayName
        SamAccountName        = $Employee.Username
        UserPrincipalName     = $UserPrincipalName
        EmployeeID            = $Employee.EmployeeID
        Department            = $Employee.Department
        Title                 = $Employee.JobTitle
        Path                  = $OUPath
        AccountPassword       = $InitialPassword
        Enabled               = $true
        ChangePasswordAtLogon = $true
        Server                = $DomainController
        ErrorAction           = 'Stop'
        PassThru              = $true
        Confirm               = $false
    }

    $Target = "$($Employee.Username) in $OUPath"

    # Request execution approval when applicable.
    if ($PSCmdlet.ShouldProcess(
        $Target,
        'Create Active Directory employee account'
    )) {
        Write-Verbose "Creating employee account: $($Employee.Username)"

        $CreatedAccount = New-ADUser @UserParameters

        return [PSCustomObject]@{
            Created           = $true
            ObjectGUID        = $CreatedAccount.ObjectGUID
            DistinguishedName = $CreatedAccount.DistinguishedName
            Message           = 'Account creation command completed.'
        }
    }

    # Report operations that were previewed or declined.
    return [PSCustomObject]@{
        Created           = $false
        ObjectGUID        = $null
        DistinguishedName = $null
        Message           = 'Account creation was not performed.'
    }
}


# ============================================================
# Account Configuration Verification
# ============================================================

function Test-EmployeeAccountConfiguration {
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee,

        [Parameter(Mandatory = $true)]
        [Guid]$ObjectGUID
    )

    Write-Verbose "Verifying employee account: $($Employee.Username)"

    # Retrieve the newly created Active Directory account.
    $Account = Get-ADUser `
        -Identity $ObjectGUID `
        -Properties EmployeeID, Department, Title, DisplayName, pwdLastSet `
        -Server $DomainController `
        -ErrorAction Stop

    # Construct expected account values.
    $ExpectedDisplayName = "$($Employee.FirstName) $($Employee.LastName)"
    $ExpectedUPN = "$($Employee.Username)@$DomainName"
    $ExpectedOU = $DepartmentOUMap[$Employee.Department]

    # Verify direct membership in the expected organizational unit.
    $OUAccounts = @(
        Get-ADUser `
            -Filter * `
            -SearchBase $ExpectedOU `
            -SearchScope OneLevel `
            -Server $DomainController `
            -ErrorAction Stop
    )

    # Compare actual account attributes against expected values.
    $VerificationChecks = [ordered]@{
        EmployeeID            = ($Account.EmployeeID -ceq $Employee.EmployeeID)
        GivenName             = ($Account.GivenName -ceq $Employee.FirstName)
        Surname               = ($Account.Surname -ceq $Employee.LastName)
        DisplayName           = ($Account.DisplayName -ceq $ExpectedDisplayName)
        SamAccountName        = ($Account.SamAccountName -ceq $Employee.Username)
        UserPrincipalName     = ($Account.UserPrincipalName -ceq $ExpectedUPN)
        Department            = ($Account.Department -ceq $Employee.Department)
        Title                 = ($Account.Title -ceq $Employee.JobTitle)
        Enabled               = ($Account.Enabled -eq $true)
        ChangePasswordAtLogon = ($Account.pwdLastSet -eq 0)
        OrganizationalUnit = ($ObjectGUID -in @(
            $OUAccounts | ForEach-Object { $_.ObjectGUID }
        ))
    }

    # Identify unsuccessful verification checks.
    $FailedChecks = @(
        $VerificationChecks.GetEnumerator() |
            Where-Object { $_.Value -ne $true } |
            ForEach-Object { $_.Key }
    )

    $TotalChecks = $VerificationChecks.Count
    $PassedChecks = $TotalChecks - $FailedChecks.Count

    $AccuracyPercentage = [Math]::Round(
        ($PassedChecks / $TotalChecks) * 100,
        2
    )

    # Return structured account verification results.
    return [PSCustomObject]@{
        Username           = $Employee.Username
        EmployeeID         = $Employee.EmployeeID
        IsValid            = ($FailedChecks.Count -eq 0)
        TotalChecks        = $TotalChecks
        PassedChecks       = $PassedChecks
        FailedCheckCount   = $FailedChecks.Count
        AccuracyPercentage = $AccuracyPercentage
        FailedChecks       = $FailedChecks
        VerificationChecks = $VerificationChecks
        DistinguishedName  = $Account.DistinguishedName
    }
}


# ============================================================
# Employee Processing and Error Handling
# ============================================================

$Results = [System.Collections.Generic.List[object]]::new()
$InitialPassword = $null

Write-Host "`nStarting employee onboarding." -ForegroundColor Cyan
Write-Host "Target domain: $DomainName"
Write-Host "Employee records: $($Employees.Count)"

try {
    foreach ($Employee in $Employees) {

        Write-Host "`nProcessing employee: $($Employee.Username)"

        # Initialize the employee processing result.
        $Result = [PSCustomObject][ordered]@{
            EmployeeID         = $Employee.EmployeeID
            Username           = $Employee.Username
            Department         = $Employee.Department
            Status             = 'Pending'
            CreationAttempted  = $false
            VerificationPassed = $false
            TotalChecks        = 0
            PassedChecks       = 0
            Message            = ''
        }

        $CreationAttempted = $false

        try {
            # Validate the employee record.
            $Validation = Test-EmployeeRecord -Employee $Employee

            if (-not $Validation.IsValid) {
                $Result.Status = 'Rejected'
                $Result.Message = $Validation.Errors -join '; '
                continue
            }

            # Check for existing Active Directory accounts.
            $Existing = Get-ExistingEmployeeAccount -Employee $Employee

            if ($Existing.Exists) {
                $Result.Status = 'Skipped'
                $Result.Message = "Existing account or identity conflict detected."
                continue
            }

            # Evaluate execution approval before requesting credentials.
            $Target = "$($Employee.Username) in $($DepartmentOUMap[$Employee.Department])"

            if (-not $PSCmdlet.ShouldProcess(
                $Target,
                'Create Active Directory employee account'
            )) {
                if ($WhatIfPreference) {
                    $Result.Status = 'Preview'
                    $Result.Message = 'Account creation previewed.'
                }
                else {
                    $Result.Status = 'Declined'
                    $Result.Message = 'Account creation was declined.'
                }

                continue
            }

            # Securely request the temporary password once per batch.
            if ($null -eq $InitialPassword) {
                $InitialPassword = Read-Host `
                    -Prompt "Enter temporary employee password" `
                    -AsSecureString
            }

            if ($InitialPassword.Length -eq 0) {
                $InitialPassword.Dispose()
                $InitialPassword = $null
                throw "The temporary password cannot be empty."
            }

            # Create the employee account.
            $CreationAttempted = $true
            $Result.CreationAttempted = $true

            $Creation = New-EmployeeAccount `
                -Employee $Employee `
                -InitialPassword $InitialPassword `
                -WhatIf:$WhatIfPreference `
                -Confirm:$false

            if (-not $Creation.Created) {
                throw "Account creation did not complete."
            }

            # Verify the newly created account.
            $Verification = Test-EmployeeAccountConfiguration `
                -Employee $Employee `
                -ObjectGUID $Creation.ObjectGUID

            $Result.VerificationPassed = $Verification.IsValid
            $Result.TotalChecks = $Verification.TotalChecks
            $Result.PassedChecks = $Verification.PassedChecks

            if ($Verification.IsValid) {
                $Result.Status = 'Success'
                $Result.Message = 'Account created and verified.'
            }
            else {
                $Result.Status = 'VerificationFailed'
                $Result.Message = "Failed checks: $($Verification.FailedChecks -join ', ')"
            }
        }
        catch {
            $Result.Status = 'Failed'
            $Result.Message = $_.Exception.Message

            if ($CreationAttempted) {
                $Result.Message += ' Account may have been partially created. Administrator review required.'
            }
        }
        finally {
            # Preserve the result regardless of the processing outcome.
            $Results.Add($Result)

            switch ($Result.Status) {
                'Success' {
                    Write-Host $Result.Message -ForegroundColor Green
                }
                'Failed' {
                    Write-Host $Result.Message -ForegroundColor Red
                }
                'VerificationFailed' {
                    Write-Host $Result.Message -ForegroundColor Red
                }
                default {
                    Write-Host $Result.Message -ForegroundColor Yellow
                }
            }
        }
    }
}
finally {
    # Stop execution timing and dispose of the temporary password.
    $Stopwatch.Stop()

    if ($null -ne $InitialPassword) {
        $InitialPassword.Dispose()
        $InitialPassword = $null
    }
}


# ============================================================
# Execution Reporting
# ============================================================

$SuccessfulAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Success' }
).Count

$RejectedAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Rejected' }
).Count

$SkippedAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Skipped' }
).Count

$FailedAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Failed' }
).Count

$VerificationFailures = @(
    $Results | Where-Object { $_.Status -eq 'VerificationFailed' }
).Count

$PreviewedAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Preview' }
).Count

$DeclinedAccounts = @(
    $Results | Where-Object { $_.Status -eq 'Declined' }
).Count

$AttemptedAccounts = @(
    $Results | Where-Object { $_.CreationAttempted -eq $true }
).Count

$TotalAttributeChecks = [int](
    $Results | Measure-Object -Property TotalChecks -Sum
).Sum

$PassedAttributeChecks = [int](
    $Results | Measure-Object -Property PassedChecks -Sum
).Sum

$EmployeeAccuracy = 'N/A'
$AttributeAccuracy = 'N/A'
$BatchCompletionPercent = 'N/A'

if (-not $WhatIfPreference) {
    $BatchCompletionPercent = [Math]::Round(
        ($SuccessfulAccounts / $Employees.Count) * 100,
        2
    )
}

if ($AttemptedAccounts -gt 0) {
    $EmployeeAccuracy = [Math]::Round(
        ($SuccessfulAccounts / $AttemptedAccounts) * 100,
        2
    )
}

if ($TotalAttributeChecks -gt 0) {
    $AttributeAccuracy = [Math]::Round(
        ($PassedAttributeChecks / $TotalAttributeChecks) * 100,
        2
    )
}

$ElapsedSeconds = [Math]::Round(
    $Stopwatch.Elapsed.TotalSeconds,
    2
)

$AverageProcessingSeconds = [Math]::Round(
    ($ElapsedSeconds / $Employees.Count),
    2
)

$Summary = [PSCustomObject][ordered]@{
    TotalRecords             = $Employees.Count
    SuccessfulAccounts       = $SuccessfulAccounts
    RejectedAccounts         = $RejectedAccounts
    SkippedAccounts          = $SkippedAccounts
    FailedAccounts           = $FailedAccounts
    VerificationFailures     = $VerificationFailures
    PreviewedAccounts        = $PreviewedAccounts
    DeclinedAccounts         = $DeclinedAccounts
    AttemptedAccounts        = $AttemptedAccounts
    TotalAttributeChecks     = $TotalAttributeChecks
    PassedAttributeChecks    = $PassedAttributeChecks
    EmployeeAccuracyPercent  = $EmployeeAccuracy
    BatchCompletionPercent   = $BatchCompletionPercent
    AttributeAccuracyPercent = $AttributeAccuracy
    ElapsedSeconds           = $ElapsedSeconds
    AverageProcessingSeconds = $AverageProcessingSeconds
}

Write-Host "`n============================================================"
Write-Host "EMPLOYEE ONBOARDING RESULTS" -ForegroundColor Cyan
Write-Host "============================================================"

$Results |
    Format-Table EmployeeID, Username, Department, Status,
        VerificationPassed, Message -AutoSize -Wrap |
    Out-Host

Write-Host "`n============================================================"
Write-Host "EXECUTION SUMMARY" -ForegroundColor Cyan
Write-Host "============================================================"

$Summary | Format-List | Out-Host
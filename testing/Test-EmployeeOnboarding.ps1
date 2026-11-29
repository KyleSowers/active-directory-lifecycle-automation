
<#
.SYNOPSIS
    Independently verifies Active Directory employee account configuration.

.DESCRIPTION
    Compares employee accounts in Active Directory against a source CSV
    dataset and evaluates eleven required configuration attributes.

    This script performs read-only validation and does not create,
    modify, disable, or delete Active Directory accounts.

.PARAMETER CsvPath
    Path to the employee onboarding CSV dataset.

.EXAMPLE
    .\testing\Test-EmployeeOnboarding.ps1 `
        -CsvPath ".\data\employees-onboarding.csv"

.NOTES
    Author: Kyle Sowers
    Project: Active Directory Lifecycle Automation
    Version: 1.0.0
    Created: November 29, 2026
    PowerShell Version: 5.1
    Required Module: ActiveDirectory
    Target Domain: corp.example.test
    Environment: Windows Server 2022

    All employee information used in this project is fictional.
#>

# ============================================================
# 1. SCRIPT PARAMETERS AND CONFIGURATION
# ============================================================

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$CsvPath
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$DomainName = 'corp.example.test'
$DomainController = 'DC01.corp.example.test'
$DomainDN = 'DC=corp,DC=example,DC=test'
$ChecksPerEmployee = 11

# ============================================================
# 2. ENVIRONMENT VALIDATION
# ============================================================

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    throw "The ActiveDirectory PowerShell module is not installed."
}

Import-Module ActiveDirectory -ErrorAction Stop

$Domain = Get-ADDomain -Server $DomainController

if (
    $Domain.DNSRoot -ne $DomainName -or
    $Domain.DistinguishedName -ne $DomainDN
) {
    throw "The connected Active Directory domain does not match the expected laboratory domain."
}

# ============================================================
# 3. DATASET VALIDATION
# ============================================================

if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {
    throw "The employee CSV file could not be located: $CsvPath"
}

$Employees = @(Import-Csv -LiteralPath $CsvPath)

if ($Employees.Count -eq 0) {
    throw "The employee CSV dataset contains no records."
}

$RequiredFields = @(
    'EmployeeID'
    'FirstName'
    'LastName'
    'Username'
    'Department'
    'JobTitle'
)

$AvailableFields = @(
    $Employees[0].PSObject.Properties.Name
)

foreach ($Field in $RequiredFields) {
    if ($Field -notin $AvailableFields) {
        throw "Required CSV column is missing: $Field"
    }
}

foreach ($Employee in $Employees) {
    foreach ($Field in $RequiredFields) {
        if ([string]::IsNullOrWhiteSpace($Employee.$Field)) {
            throw "The verification dataset contains an incomplete employee record."
        }
    }

    if ($Employee.Department -notin @('IT', 'HR', 'Sales')) {
        throw "Invalid department in verification dataset: $($Employee.Department)"
    }
}

if (
    @($Employees.EmployeeID | Sort-Object -Unique).Count -ne $Employees.Count -or
    @($Employees.Username | Sort-Object -Unique).Count -ne $Employees.Count
) {
    throw "The verification dataset contains duplicate employee identifiers."
}

# ============================================================
# 4. INDEPENDENT EMPLOYEE ACCOUNT VERIFICATION
# ============================================================

Write-Host "`nStarting independent employee verification." -ForegroundColor Cyan
Write-Host "Target domain: $DomainName"
Write-Host "Employee records: $($Employees.Count)"

$VerificationResults = @(
    foreach ($Employee in $Employees) {

        $Account = $null

        try {
            $Account = Get-ADUser `
                -Identity $Employee.Username `
                -Server $DomainController `
                -Properties EmployeeID,
                    Department,
                    Title,
                    DisplayName,
                    pwdLastSet `
                -ErrorAction Stop
        }
        catch [Microsoft.ActiveDirectory.Management.ADIdentityNotFoundException] {
            [PSCustomObject]@{
                EmployeeID   = $Employee.EmployeeID
                Username     = $Employee.Username
                Department   = $Employee.Department
                PassedChecks = 0
                TotalChecks  = $ChecksPerEmployee
                Status       = 'Missing'
                FailedChecks = 'Account not found'
            }

            continue
        }
        catch {
            [PSCustomObject]@{
                EmployeeID   = $Employee.EmployeeID
                Username     = $Employee.Username
                Department   = $Employee.Department
                PassedChecks = 0
                TotalChecks  = $ChecksPerEmployee
                Status       = 'Error'
                FailedChecks = $_.Exception.Message
            }

            continue
        }

        $ExpectedName = "$($Employee.FirstName) $($Employee.LastName)"
        $ExpectedUPN = "$($Employee.Username)@$DomainName"
        $ExpectedOU = "OU=$($Employee.Department),$DomainDN"

        $Checks = [ordered]@{
            EmployeeID = (
                $Account.EmployeeID -ceq $Employee.EmployeeID
            )

            FirstName = (
                $Account.GivenName -ceq $Employee.FirstName
            )

            LastName = (
                $Account.Surname -ceq $Employee.LastName
            )

            DisplayName = (
                $Account.DisplayName -ceq $ExpectedName
            )

            Username = (
                $Account.SamAccountName -ceq $Employee.Username
            )

            UPN = (
                $Account.UserPrincipalName -ceq $ExpectedUPN
            )

            Department = (
                $Account.Department -ceq $Employee.Department
            )

            JobTitle = (
                $Account.Title -ceq $Employee.JobTitle
            )

            Enabled = (
                $Account.Enabled -eq $true
            )

            PasswordChangeRequired = (
                $Account.pwdLastSet -eq 0
            )

            OrganizationalUnit = (
                $Account.DistinguishedName -eq "CN=$ExpectedName,$ExpectedOU"
            )
        }

        $PassedChecks = @(
            $Checks.Values | Where-Object { $_ -eq $true }
        ).Count

        $FailedChecks = @(
            $Checks.GetEnumerator() |
                Where-Object { $_.Value -ne $true } |
                ForEach-Object { $_.Key }
        )

        $Status = if ($PassedChecks -eq $Checks.Count) {
            'Passed'
        }
        else {
            'Failed'
        }

        [PSCustomObject]@{
            EmployeeID   = $Employee.EmployeeID
            Username     = $Employee.Username
            Department   = $Employee.Department
            PassedChecks = $PassedChecks
            TotalChecks  = $Checks.Count
            Status       = $Status
            FailedChecks = $FailedChecks -join ', '
        }
    }
)

# ============================================================
# 5. VERIFICATION SUMMARY CALCULATIONS
# ============================================================

$ExpectedEmployees = $Employees.Count

$PassedEmployees = @(
    $VerificationResults |
        Where-Object { $_.Status -eq 'Passed' }
).Count

$FailedEmployees = @(
    $VerificationResults |
        Where-Object { $_.Status -eq 'Failed' }
).Count

$MissingEmployees = @(
    $VerificationResults |
        Where-Object { $_.Status -eq 'Missing' }
).Count

$VerificationErrors = @(
    $VerificationResults |
        Where-Object { $_.Status -eq 'Error' }
).Count

$TotalExpectedChecks = $ExpectedEmployees * $ChecksPerEmployee

$TotalPassedChecks = (
    $VerificationResults |
        Measure-Object -Property PassedChecks -Sum
).Sum

$EmployeeAccuracy = [Math]::Round(
    ($PassedEmployees / $ExpectedEmployees) * 100,
    2
)

$AttributeAccuracy = [Math]::Round(
    ($TotalPassedChecks / $TotalExpectedChecks) * 100,
    2
)

$OverallStatus = if (
    $PassedEmployees -eq $ExpectedEmployees -and
    $TotalPassedChecks -eq $TotalExpectedChecks
) {
    'Passed'
}
else {
    'Failed'
}

# ============================================================
# 6. STRUCTURED VERIFICATION SUMMARY
# ============================================================

$Summary = [PSCustomObject]@{
    ExpectedEmployees        = $ExpectedEmployees
    VerifiedEmployees        = $PassedEmployees
    FailedEmployees          = $FailedEmployees
    MissingEmployees         = $MissingEmployees
    VerificationErrors       = $VerificationErrors
    TotalExpectedChecks      = $TotalExpectedChecks
    TotalPassedChecks        = $TotalPassedChecks
    EmployeeAccuracyPercent  = $EmployeeAccuracy
    AttributeAccuracyPercent = $AttributeAccuracy
    OverallStatus            = $OverallStatus
}

# ============================================================
# 7. CONSOLE REPORTING
# ============================================================

Write-Host "`n============================================================"
Write-Host "INDEPENDENT EMPLOYEE VERIFICATION RESULTS" -ForegroundColor Cyan
Write-Host "============================================================"

$VerificationResults |
    Format-Table EmployeeID,
        Username,
        Department,
        PassedChecks,
        TotalChecks,
        Status,
        FailedChecks -AutoSize |
    Out-Host

Write-Host "`n============================================================"
Write-Host "INDEPENDENT VERIFICATION SUMMARY" -ForegroundColor Cyan
Write-Host "============================================================"

$Summary | Format-List | Out-Host

if ($OverallStatus -eq 'Passed') {
    Write-Host "PASS: All employee configuration checks passed." -ForegroundColor Green
}
else {
    Write-Host "FAIL: One or more employee verification checks did not pass." -ForegroundColor Red
}

# ============================================================
# 8. RETURN STRUCTURED RESULTS
# ============================================================

[PSCustomObject]@{
    Summary = $Summary
    Results = $VerificationResults
}

<#
.SYNOPSIS
    Automates employee offboarding within Active Directory.

.DESCRIPTION
    Processes employee separation requests from a CSV file and
    disables existing Active Directory employee accounts.

    The script validates employee information, verifies account
    identity, detects previously disabled accounts, and performs
    controlled account deactivation.

    Following deactivation, the script verifies the resulting
    account status and preservation of existing employee
    information and organizational unit placement.

    Structured execution results and performance measurements
    support operational reporting, troubleshooting, and comparison
    against the manual employee offboarding benchmark.

.PARAMETER CsvPath
    Specifies the path to the CSV file containing employee
    offboarding requests.

    Required CSV columns:
        EmployeeID
        Username
        Reason

.EXAMPLE
    .\scripts\Invoke-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv"

    Processes the standard employee offboarding dataset.

.EXAMPLE
    .\scripts\Invoke-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv" -WhatIf

    Previews employee account deactivation without modifying
    Active Directory accounts.

.EXAMPLE
    .\scripts\Invoke-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv" -Confirm

    Requests confirmation before performing account deactivation.

.NOTES
    Author: Kyle Sowers
    Project: Active Directory Lifecycle Automation
    Version: 1.0.0
    Created: November 29, 2026

    Requirements:
        Windows PowerShell 5.1
        Active Directory PowerShell Module
        Windows Server 2022
        Authorized Active Directory administrative access

    Target Environment:
        Domain: corp.example.test
        Domain Controller: DC01.corp.example.test

    Operational Boundaries:
        Does not delete employee accounts.
        Does not move employee accounts between organizational units.
        Does not remove security group memberships.
        Does not reset employee passwords.
        Does not intentionally modify unrelated account attributes.
        Does not guarantee termination of existing authenticated sessions.

    Security:
        Uses fictional employee information.
        Does not store credentials within the script or CSV datasets.
        Intended for an isolated educational lab environment.

    Performance Objectives:
        Achieve at least 50 percent processing time reduction
        compared with the manual offboarding benchmark.

        Achieve 100 percent deactivation accuracy for valid
        employee offboarding requests.
#>

# ============================================================
# SCRIPT PARAMETERS AND EXECUTION CONFIGURATION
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

# Enforce consistent PowerShell scripting behavior.
Set-StrictMode -Version 2.0

# Convert non-terminating errors into terminating errors.
$ErrorActionPreference = 'Stop'

# Start measuring total script processing time.
$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

# ============================================================
# ACTIVE DIRECTORY ENVIRONMENT VALIDATION
# ============================================================

# Define the authorized Active Directory environment.
$DomainName = 'corp.example.test'
$DomainController = 'DC01.corp.example.test'
$DomainDN = 'DC=corp,DC=example,DC=test'
# Define authorized employee organizational units.
$AuthorizedOUs = @(
    "OU=IT,$DomainDN"
    "OU=HR,$DomainDN"
    "OU=Sales,$DomainDN"
)

Write-Verbose "Validating Active Directory environment."

try {
    # Verify that the Active Directory module is available.
    if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
        throw "The Active Directory PowerShell module is not installed."
    }

    # Import the Active Directory administration module.
    Import-Module ActiveDirectory -ErrorAction Stop

    # Retrieve the target Active Directory domain.
    $Domain = Get-ADDomain `
        -Identity $DomainName `
        -Server $DomainController `
        -ErrorAction Stop

    # Verify the expected domain DNS name.
    if ($Domain.DNSRoot -ne $DomainName) {
        throw "Unexpected Active Directory domain: $($Domain.DNSRoot)"
    }

    # Verify the expected domain distinguished name.
    if ($Domain.DistinguishedName -ne $DomainDN) {
        throw "Unexpected domain distinguished name: $($Domain.DistinguishedName)"
    }

    Write-Verbose "Active Directory module successfully loaded."
    Write-Verbose "Domain validated: $DomainName"
    Write-Verbose "Target domain controller: $DomainController"

    Write-Host "Active Directory environment validation passed." `
        -ForegroundColor Green
}
catch {
    $Stopwatch.Stop()

    throw "Active Directory environment validation failed: $($_.Exception.Message)"
}

# ============================================================
# CSV IMPORT AND EMPLOYEE RECORD VALIDATION
# ============================================================

# Define required CSV columns.
$RequiredFields = @(
    'EmployeeID'
    'Username'
    'Reason'
)

Write-Verbose "Validating employee offboarding CSV file."

try {
    # Verify that the supplied path identifies an existing file.
    if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {
        throw "CSV file not found: $CsvPath"
    }

    # Verify that the supplied file has a CSV extension.
    if ([System.IO.Path]::GetExtension($CsvPath) -ne '.csv') {
        throw "The supplied file must have a .csv extension."
    }

    # Import employee separation requests.
    $Employees = @(
        Import-Csv -LiteralPath $CsvPath -ErrorAction Stop
    )

    # Verify that the CSV contains employee records.
    if ($Employees.Count -eq 0) {
        throw "The CSV file does not contain employee records."
    }

    # Retrieve the imported CSV column names.
    $CsvHeaders = @(
        $Employees[0].PSObject.Properties.Name
    )

    # Verify that all required columns are present.
    $MissingHeaders = @(
        $RequiredFields | Where-Object {
            $_ -notin $CsvHeaders
        }
    )

    if ($MissingHeaders.Count -gt 0) {
        throw "Missing required CSV columns: $($MissingHeaders -join ', ')"
    }

    Write-Host "CSV file validation passed." `
        -ForegroundColor Green

    Write-Host "Employee offboarding requests imported: $($Employees.Count)" `
        -ForegroundColor Cyan
}
catch {
    $Stopwatch.Stop()

    throw "CSV import validation failed: $($_.Exception.Message)"
}


# ============================================================
# EMPLOYEE RECORD VALIDATION FUNCTION
# ============================================================

function Test-EmployeeRecord {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee
    )

    # Initialize the employee validation error collection.
    $ValidationErrors = [System.Collections.Generic.List[string]]::new()

    # Verify that all required fields contain values.
    foreach ($Field in $RequiredFields) {
        if ([string]::IsNullOrWhiteSpace(
            [string]$Employee.$Field
        )) {
            $ValidationErrors.Add(
                "Required field is missing or empty: $Field"
            )
        }
    }

    # Validate the employee identifier format.
    if (-not [string]::IsNullOrWhiteSpace($Employee.EmployeeID)) {
       if ($Employee.EmployeeID -cnotmatch '^EMP[0-9]{3}$') {
            $ValidationErrors.Add(
                "Invalid employee identifier format: $($Employee.EmployeeID)"
            )
        }
    }

    # Validate the username format.
    if (-not [string]::IsNullOrWhiteSpace($Employee.Username)) {
        if ($Employee.Username -cnotmatch '^[a-z][a-z0-9]{0,19}$') {
            $ValidationErrors.Add(
                "Invalid username format: $($Employee.Username)"
            )
        }
    }

    # Return structured employee validation results.
    return [PSCustomObject]@{
        IsValid = ($ValidationErrors.Count -eq 0)
        Errors  = $ValidationErrors.ToArray()
    }
}

# ============================================================
# AUTHORIZED ORGANIZATIONAL UNIT VALIDATION
# ============================================================

function Test-AuthorizedEmployeeOU {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [guid]$ObjectGUID
    )

    # Search only the authorized employee organizational units.
    foreach ($OU in $AuthorizedOUs) {

        $OUAccounts = @(
            Get-ADUser `
                -Filter * `
                -SearchBase $OU `
                -SearchScope OneLevel `
                -Server $DomainController `
                -ErrorAction Stop
        )

        # Verify that the employee is directly within this OU.
        if ($ObjectGUID -in @(
            $OUAccounts | ForEach-Object { $_.ObjectGUID }
        )) {
            return $true
        }
    }

    # The account is outside the authorized employee OUs.
    return $false
}

# ============================================================
# EMPLOYEE ACCOUNT LOOKUP AND IDENTITY VERIFICATION
# ============================================================

function Get-EmployeeAccount {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee
    )

    Write-Verbose "Searching for employee account: $($Employee.Username)"

    try {
        # Retrieve the existing Active Directory account.
        $Account = Get-ADUser `
            -Identity $Employee.Username `
            -Server $DomainController `
            -Properties EmployeeID, Department, Title, DisplayName,
                UserPrincipalName, MemberOf, pwdLastSet `
            -ErrorAction Stop
    }
    catch [Microsoft.ActiveDirectory.Management.ADIdentityNotFoundException] {
        # Return a controlled result when the account does not exist.
        return [PSCustomObject]@{
            Exists           = $false
            IdentityVerified = $false
            IsEnabled        = $null
            Account          = $null
            Message          = "Employee account was not found."
        }
    }
    catch {
        # Escalate unexpected directory lookup failures.
        throw "Active Directory account lookup failed: $($_.Exception.Message)"
    }

    # Verify that the account belongs to the expected domain.
    if ($Account.DistinguishedName -notlike "*,$DomainDN") {
        return [PSCustomObject]@{
            Exists           = $true
            IdentityVerified = $false
            IsEnabled        = $Account.Enabled
            Account          = $null
            Message          = "Account is outside the expected domain."
        }
    }

    # Verify that the returned username matches the request.
    if ($Account.SamAccountName -cne $Employee.Username) {
        return [PSCustomObject]@{
            Exists           = $true
            IdentityVerified = $false
            IsEnabled        = $Account.Enabled
            Account          = $null
            Message          = "Employee username does not match."
        }
    }

    # Verify that the employee identifier matches the request.
    if ($Account.EmployeeID -cne $Employee.EmployeeID) {
        return [PSCustomObject]@{
            Exists           = $true
            IdentityVerified = $false
            IsEnabled        = $Account.Enabled
            Account          = $null
            Message          = "Employee identifier does not match."
        }
    }

    # Verify that the account is within an authorized employee OU.
    if (-not (Test-AuthorizedEmployeeOU `
        -ObjectGUID $Account.ObjectGUID)) {

        return [PSCustomObject]@{
            Exists           = $true
            IdentityVerified = $false
            IsEnabled        = $Account.Enabled
            Account          = $null
            Message          = "Account is outside the authorized employee OUs."
        }
    }

    # Confirm successful employee identity verification.
    Write-Verbose "Employee identity verified: $($Employee.EmployeeID)"

    # Return the verified account and its current status.
    return [PSCustomObject]@{
        Exists           = $true
        IdentityVerified = $true
        IsEnabled        = $Account.Enabled
        Account          = $Account
        Message          = "Employee account identity successfully verified."
    }
}

# ============================================================
# EMPLOYEE ACCOUNT DEACTIVATION FUNCTION
# ============================================================

function Disable-EmployeeAccount {
    [CmdletBinding(
        SupportsShouldProcess = $true,
        ConfirmImpact = 'Medium'
    )]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee,

        [Parameter(Mandatory = $true)]
        [guid]$ObjectGUID
    )

    Write-Verbose "Preparing account deactivation: $($Employee.Username)"

    # Retrieve the account using its unique object identifier.
    $Account = Get-ADUser `
        -Identity $ObjectGUID `
        -Server $DomainController `
        -Properties EmployeeID `
        -ErrorAction Stop

    # Revalidate the account domain before modification.
    if ($Account.DistinguishedName -notlike "*,$DomainDN") {
        throw "Account is outside the expected domain."
    }

    # Revalidate employee identity before modification.
    if (
        ($Account.SamAccountName -cne $Employee.Username) -or
        ($Account.EmployeeID -cne $Employee.EmployeeID)
    ) {
        throw "Employee identity changed before account deactivation."
    }

    # Revalidate authorized organizational unit placement.
    if (-not (Test-AuthorizedEmployeeOU `
        -ObjectGUID $Account.ObjectGUID)) {

        throw "Account is outside the authorized employee OUs."
    }

    # Verify that the account is still enabled.
    if (-not $Account.Enabled) {
        return [PSCustomObject]@{
            Disabled        = $false
            AlreadyDisabled = $true
            ObjectGUID      = $ObjectGUID
            Message         = "Employee account is already disabled."
        }
    }

    # Define the target for execution confirmation.
    $Target = "$($Employee.Username) ($($Employee.EmployeeID))"

    # Perform controlled account deactivation.
    if ($PSCmdlet.ShouldProcess(
        $Target,
        'Disable Active Directory employee account'
    )) {
        Disable-ADAccount `
            -Identity $ObjectGUID `
            -Server $DomainController `
            -WhatIf:$WhatIfPreference `
            -Confirm:$false `
            -ErrorAction Stop

        return [PSCustomObject]@{
            Disabled        = $true
            AlreadyDisabled = $false
            ObjectGUID      = $ObjectGUID
            Message         = "Account deactivation command completed."
        }
    }

    # Return a controlled result when execution is not authorized.
    return [PSCustomObject]@{
        Disabled        = $false
        AlreadyDisabled = $false
        ObjectGUID      = $ObjectGUID
        Message         = "Account deactivation was not performed."
    }
}

# ============================================================
# EMPLOYEE OFFBOARDING CONFIGURATION VERIFICATION
# ============================================================

function Test-EmployeeOffboardingConfiguration {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [PSCustomObject]$Employee,

        [Parameter(Mandatory = $true)]
        [Microsoft.ActiveDirectory.Management.ADUser]$OriginalAccount
    )

    Write-Verbose "Verifying offboarding configuration: $($Employee.Username)"

    # Retrieve the account following deactivation.
    $CurrentAccount = Get-ADUser `
        -Identity $OriginalAccount.ObjectGUID `
        -Server $DomainController `
        -Properties EmployeeID, Department, Title, DisplayName,
            UserPrincipalName, MemberOf, pwdLastSet `
        -ErrorAction Stop

    # Collect original direct group memberships.
    $OriginalGroups = @(
        $OriginalAccount.MemberOf |
            Where-Object { $null -ne $_ } |
            Sort-Object
    )

    # Collect current direct group memberships.
    $CurrentGroups = @(
        $CurrentAccount.MemberOf |
            Where-Object { $null -ne $_ } |
            Sort-Object
    )

    # Compare direct group memberships without relying on order.
    $GroupMembershipUnchanged = (
        ($OriginalGroups.Count -eq $CurrentGroups.Count) -and
        (($OriginalGroups -join "`n") -ceq
            ($CurrentGroups -join "`n"))
    )

    # Define individual account configuration checks.
    $VerificationChecks = [ordered]@{
        ObjectGUID = (
            $CurrentAccount.ObjectGUID -eq
            $OriginalAccount.ObjectGUID
        )

        EmployeeID = (
            ($CurrentAccount.EmployeeID -ceq $Employee.EmployeeID) -and
            ($CurrentAccount.EmployeeID -ceq $OriginalAccount.EmployeeID)
        )

        SamAccountName = (
            ($CurrentAccount.SamAccountName -ceq $Employee.Username) -and
            ($CurrentAccount.SamAccountName -ceq $OriginalAccount.SamAccountName)
        )

        AccountDisabled = (
            $CurrentAccount.Enabled -eq $false
        )

        DistinguishedName = (
            $CurrentAccount.DistinguishedName -ceq
            $OriginalAccount.DistinguishedName
        )

        GivenName = (
            $CurrentAccount.GivenName -ceq
            $OriginalAccount.GivenName
        )

        Surname = (
            $CurrentAccount.Surname -ceq
            $OriginalAccount.Surname
        )

        DisplayName = (
            $CurrentAccount.DisplayName -ceq
            $OriginalAccount.DisplayName
        )

        UserPrincipalName = (
            $CurrentAccount.UserPrincipalName -ceq
            $OriginalAccount.UserPrincipalName
        )

        Department = (
            $CurrentAccount.Department -ceq
            $OriginalAccount.Department
        )

        JobTitle = (
            $CurrentAccount.Title -ceq
            $OriginalAccount.Title
        )

        GroupMembership = $GroupMembershipUnchanged

        PasswordLastSet = (
            $CurrentAccount.pwdLastSet -eq
            $OriginalAccount.pwdLastSet
        )

        AccountName = (
            $CurrentAccount.Name -ceq
            $OriginalAccount.Name
        )

        SecurityIdentifier = (
            $CurrentAccount.SID.Value -eq
            $OriginalAccount.SID.Value
        )
    }

    # Identify unsuccessful configuration checks.
    $FailedChecks = @(
        $VerificationChecks.GetEnumerator() |
            Where-Object { $_.Value -ne $true } |
            ForEach-Object { $_.Key }
    )

    # Calculate verification results.
    $TotalChecks = $VerificationChecks.Count
    $FailedCheckCount = $FailedChecks.Count
    $PassedChecks = $TotalChecks - $FailedCheckCount

    $AccuracyPercentage = [Math]::Round(
        ($PassedChecks / $TotalChecks) * 100,
        2
    )

    # Return structured account verification results.
    return [PSCustomObject]@{
        Username            = $Employee.Username
        EmployeeID          = $Employee.EmployeeID
        IsValid             = ($FailedCheckCount -eq 0)
        TotalChecks         = $TotalChecks
        PassedChecks        = $PassedChecks
        FailedCheckCount    = $FailedCheckCount
        AccuracyPercentage  = $AccuracyPercentage
        FailedChecks        = $FailedChecks
        VerificationChecks  = $VerificationChecks
        Enabled             = $CurrentAccount.Enabled
        DistinguishedName   = $CurrentAccount.DistinguishedName
        ObjectGUID          = $CurrentAccount.ObjectGUID
    }
}

# ============================================================
# MAIN EMPLOYEE OFFBOARDING PROCESSING LOOP
# ============================================================

# Initialize the collection of employee processing results.
$Results = [System.Collections.Generic.List[object]]::new()

Write-Host ""
Write-Host "Starting employee offboarding processing." `
    -ForegroundColor Cyan

try {
    foreach ($Employee in $Employees) {

        # Initialize the individual employee processing result.
        $Result = [PSCustomObject]@{
            EmployeeID           = $Employee.EmployeeID
            Username             = $Employee.Username
            Reason               = $Employee.Reason
            Status               = 'Pending'
            DeactivationAttempted = $false
            VerificationPassed   = $false
            TotalChecks          = 0
            PassedChecks         = 0
            Message              = ''
        }

        try {
            Write-Verbose "Processing employee: $($Employee.EmployeeID)"

            # ------------------------------------------------
            # STEP 1: VALIDATE EMPLOYEE RECORD
            # ------------------------------------------------

            $RecordValidation = Test-EmployeeRecord `
                -Employee $Employee

            if (-not $RecordValidation.IsValid) {
                $Result.Status = 'Rejected'
                $Result.Message = $RecordValidation.Errors -join '; '

                continue
            }

            # ------------------------------------------------
            # STEP 2: LOCATE AND VERIFY EMPLOYEE ACCOUNT
            # ------------------------------------------------

            $AccountLookup = Get-EmployeeAccount `
                -Employee $Employee

            if (-not $AccountLookup.Exists) {
                $Result.Status = 'Rejected'
                $Result.Message = $AccountLookup.Message

                continue
            }

            if (-not $AccountLookup.IdentityVerified) {
                $Result.Status = 'Rejected'
                $Result.Message = $AccountLookup.Message

                continue
            }

            # ------------------------------------------------
            # STEP 3: CHECK EXISTING ACCOUNT STATUS
            # ------------------------------------------------

            if (-not $AccountLookup.IsEnabled) {
                $Result.Status = 'Skipped'
                $Result.Message = "Employee account is already disabled."

                continue
            }

            # Retain the original account configuration.
            $OriginalAccount = $AccountLookup.Account

            # ------------------------------------------------
            # STEP 4: REQUEST EXECUTION AUTHORIZATION
            # ------------------------------------------------

            $Target = "$($Employee.Username) ($($Employee.EmployeeID))"

            if (-not $PSCmdlet.ShouldProcess(
                $Target,
                'Disable Active Directory employee account'
            )) {
                if ($WhatIfPreference) {
                    $Result.Status = 'Preview'
                    $Result.Message = "Account deactivation previewed."
                }
                else {
                    $Result.Status = 'Declined'
                    $Result.Message = "Account deactivation was declined."
                }

                continue
            }

            # ------------------------------------------------
            # STEP 5: PERFORM ACCOUNT DEACTIVATION
            # ------------------------------------------------

            $Result.DeactivationAttempted = $true

            # Initialize the expected verification check count.
            $Result.TotalChecks = 15

            $DeactivationResult = Disable-EmployeeAccount `
                -Employee $Employee `
                -ObjectGUID $OriginalAccount.ObjectGUID `
                -WhatIf:$WhatIfPreference `
                -Confirm:$false

            # Handle accounts disabled after the initial lookup.
            if ($DeactivationResult.AlreadyDisabled) {
                $Result.Status = 'Skipped'
                $Result.DeactivationAttempted = $false
                $Result.TotalChecks = 0
                $Result.Message = $DeactivationResult.Message

                continue
            }

            # Verify that the deactivation command completed.
            if (-not $DeactivationResult.Disabled) {
                throw $DeactivationResult.Message
            }

            # ------------------------------------------------
            # STEP 6: VERIFY ACCOUNT CONFIGURATION
            # ------------------------------------------------

            $Verification = Test-EmployeeOffboardingConfiguration `
                -Employee $Employee `
                -OriginalAccount $OriginalAccount

            $Result.VerificationPassed = $Verification.IsValid
            $Result.TotalChecks = $Verification.TotalChecks
            $Result.PassedChecks = $Verification.PassedChecks

            # ------------------------------------------------
            # STEP 7: RECORD FINAL EMPLOYEE OUTCOME
            # ------------------------------------------------

            if ($Verification.IsValid) {
                $Result.Status = 'Success'
                $Result.Message = "Account disabled and configuration verified."
            }
            else {
                $Result.Status = 'VerificationFailed'

                $Result.Message = (
                    "Account deactivation completed, but verification failed: " +
                    ($Verification.FailedChecks -join ', ')
                )
            }
        }
        catch {
            # Record unexpected employee processing failures.
            $Result.Status = 'Failed'
            $Result.Message = $_.Exception.Message

            if ($Result.DeactivationAttempted) {
                $Result.Message += (
                    " Account state may have changed. " +
                    "Independent verification is required."
                )
            }
        }
        finally {
            # Retain the result regardless of processing outcome.
            $Results.Add($Result)

            # Assign an appropriate console reporting color.
            $StatusColor = switch ($Result.Status) {
                'Success'            { 'Green' }
                'Rejected'           { 'Yellow' }
                'Skipped'            { 'Yellow' }
                'Preview'            { 'Cyan' }
                'Declined'           { 'Yellow' }
                'VerificationFailed' { 'Red' }
                'Failed'             { 'Red' }
                default              { 'White' }
            }

            Write-Host (
                "[{0}] {1} - {2}" -f
                $Result.Status,
                $Result.Username,
                $Result.Message
            ) -ForegroundColor $StatusColor
        }
    }
}
finally {
    # Stop performance measurement before final reporting.
    $Stopwatch.Stop()
}

# ============================================================
# EXECUTION SUMMARY AND PERFORMANCE REPORTING
# ============================================================

# Calculate employee processing outcomes.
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

# Calculate attempted account deactivations.
$AttemptedAccounts = @(
    $Results | Where-Object {
        $_.DeactivationAttempted -eq $true
    }
).Count

# Initialize aggregate verification counts.
$TotalAttributeChecks = 0
$PassedAttributeChecks = 0

# Aggregate individual employee configuration checks.
foreach ($Result in $Results) {
    $TotalAttributeChecks += $Result.TotalChecks
    $PassedAttributeChecks += $Result.PassedChecks
}

# Initialize accuracy measurements.
$EmployeeAccuracy = 'N/A'
$AttributeAccuracy = 'N/A'
$BatchCompletionPercent = 'N/A'

# Calculate employee-level deactivation accuracy.
if ($AttemptedAccounts -gt 0) {
    $EmployeeAccuracy = [Math]::Round(
        ($SuccessfulAccounts / $AttemptedAccounts) * 100,
        2
    )
}

# Calculate configuration-level verification accuracy.
if ($TotalAttributeChecks -gt 0) {
    $AttributeAccuracy = [Math]::Round(
        ($PassedAttributeChecks / $TotalAttributeChecks) * 100,
        2
    )
}

# Calculate successful completion across all submitted requests.
if (-not $WhatIfPreference) {
    $BatchCompletionPercent = [Math]::Round(
        ($SuccessfulAccounts / $Employees.Count) * 100,
        2
    )
}

# Calculate execution performance measurements.
$ElapsedSeconds = [Math]::Round(
    $Stopwatch.Elapsed.TotalSeconds,
    2
)

$AverageProcessingSeconds = [Math]::Round(
    ($Stopwatch.Elapsed.TotalSeconds / $Employees.Count),
    2
)

# Create the structured execution summary.
$Summary = [PSCustomObject]@{
    TotalRequests             = $Employees.Count
    SuccessfulAccounts        = $SuccessfulAccounts
    RejectedAccounts          = $RejectedAccounts
    SkippedAccounts           = $SkippedAccounts
    FailedAccounts            = $FailedAccounts
    VerificationFailures      = $VerificationFailures
    PreviewedAccounts         = $PreviewedAccounts
    DeclinedAccounts          = $DeclinedAccounts
    AttemptedAccounts         = $AttemptedAccounts
    TotalAttributeChecks      = $TotalAttributeChecks
    PassedAttributeChecks     = $PassedAttributeChecks
    EmployeeAccuracyPercent   = $EmployeeAccuracy
    AttributeAccuracyPercent  = $AttributeAccuracy
    BatchCompletionPercent    = $BatchCompletionPercent
    ElapsedSeconds            = $ElapsedSeconds
    AverageProcessingSeconds  = $AverageProcessingSeconds
}


# ============================================================
# CONSOLE EXECUTION REPORT
# ============================================================

Write-Host ""
Write-Host "============================================================" `
    -ForegroundColor Cyan

Write-Host "EMPLOYEE OFFBOARDING RESULTS" `
    -ForegroundColor Cyan

Write-Host "============================================================" `
    -ForegroundColor Cyan

$Results |
    Select-Object EmployeeID, Username, Status,
        VerificationPassed, PassedChecks, TotalChecks |
    Format-Table -AutoSize |
    Out-Host

Write-Host ""
Write-Host "============================================================" `
    -ForegroundColor Cyan

Write-Host "OFFBOARDING EXECUTION SUMMARY" `
    -ForegroundColor Cyan

Write-Host "============================================================" `
    -ForegroundColor Cyan

$Summary |
    Format-List |
    Out-Host


# ============================================================
# STRUCTURED SCRIPT OUTPUT
# ============================================================

[PSCustomObject]@{
    Summary = $Summary
    Results = $Results.ToArray()
}
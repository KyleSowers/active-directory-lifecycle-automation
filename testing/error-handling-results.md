
# Employee Lifecycle Automation — Error Handling and Safety Test Results

## 1. Document Information

| Field | Details |
|---|---|
| Project | Active Directory Lifecycle Automation |
| Author | Kyle Sowers |
| Document Version | 1.0.0 |
| Test Date | November 29, 2026 |
| Project Phase | Testing |
| Environment | Isolated Active Directory Laboratory |
| Domain Controller | DC01 |
| Active Directory Domain | corp.example.test |
| Test Status | Passed |

---

## 2. Purpose

The purpose of this testing milestone was to evaluate the employee lifecycle automation solution beyond standard successful account creation and deactivation scenarios.

Testing focused on determining whether the PowerShell scripts could:

- Reject invalid employee records.
- Identify missing required information.
- Prevent duplicate account creation.
- Reject requests targeting nonexistent accounts.
- Detect employee identity mismatches.
- Skip accounts that were already disabled.
- Continue processing valid requests following invalid requests.
- Preview proposed operations without modifying Active Directory.
- Prevent offboarding outside authorized organizational units.
- Respect explicit administrator confirmation decisions.
- Preserve existing employee accounts and their expected enabled states.

These tests support the project's accuracy, consistency, and operational safety objectives.

The mixed-record and safety test execution times are documented separately from the original manual and automated performance benchmarks.

---

## 3. Testing Environment

| Component | Configuration |
|---|---|
| Virtualization Platform | Oracle VirtualBox |
| Server Operating System | Windows Server 2022 Standard Evaluation |
| Domain Controller | DC01 |
| Domain | corp.example.test |
| NetBIOS Domain | CORP |
| IPv4 Address | 192.168.50.10 |
| Subnet | 192.168.50.0/24 |
| Virtual Network | CorpLab |
| Network Type | Internal Network |
| PowerShell | Windows PowerShell 5.1 |
| Directory Service | Active Directory Domain Services |
| Authorized Employee OUs | IT, HR, Sales |
| Execution Directory | C:\ADLifecycle |

All testing was conducted using fictional employee information within the isolated laboratory environment.

No production employee accounts, enterprise systems, or organizational credentials were used.

---

## 4. Testing Components

### 4.1 Automation Scripts

| Script | Purpose |
|---|---|
| [Invoke-EmployeeOnboarding.ps1](../scripts/Invoke-EmployeeOnboarding.ps1) | Automates employee account creation and departmental assignment |
| [Invoke-EmployeeOffboarding.ps1](../scripts/Invoke-EmployeeOffboarding.ps1) | Automates employee account deactivation |

### 4.2 Independent Verification Scripts

| Script | Purpose |
|---|---|
| [Test-EmployeeOnboarding.ps1](Test-EmployeeOnboarding.ps1) | Independently validates employee account configuration |
| [Test-EmployeeOffboarding.ps1](Test-EmployeeOffboarding.ps1) | Independently validates account deactivation and configuration preservation |

### 4.3 Mixed-Record Datasets

| Dataset | Records |
|---|---:|
| [employees-onboarding-errors.csv](../data/employees-onboarding-errors.csv) | 5 |
| [employees-offboarding-errors.csv](../data/employees-offboarding-errors.csv) | 5 |
| Total | 10 |

Additional temporary CSV files were generated locally for independent verification, unauthorized OU testing, and explicit confirmation testing.

Temporary execution files and configuration snapshots were retained within the laboratory logs directory rather than committed to the repository.

---

## 5. Acceptance Criteria

The following acceptance criteria were established for error handling and safety validation.

| ID | Acceptance Criterion |
|---|---|
| ERR-AC01 | Reject onboarding requests containing invalid departments |
| ERR-AC02 | Reject onboarding requests missing required usernames |
| ERR-AC03 | Reject onboarding requests missing required job titles |
| ERR-AC04 | Skip existing employee accounts or identity conflicts |
| ERR-AC05 | Continue onboarding processing following invalid requests |
| ERR-AC06 | Preserve account counts and enabled states during onboarding preview |
| ERR-AC07 | Independently verify valid mixed-record onboarding |
| ERR-AC08 | Reject offboarding requests targeting nonexistent accounts |
| ERR-AC09 | Reject offboarding requests missing required usernames |
| ERR-AC10 | Reject mismatched employee identifiers |
| ERR-AC11 | Skip already-disabled employee accounts |
| ERR-AC12 | Continue offboarding processing following invalid requests |
| ERR-AC13 | Preserve account counts and enabled states during offboarding preview |
| ERR-AC14 | Independently verify valid mixed-record offboarding |
| ERR-AC15 | Reject offboarding outside authorized employee OUs |
| ERR-AC16 | Preserve the unauthorized OU test account's enabled state and location |
| ERR-AC17 | Respect declined administrator confirmation during offboarding |
| ERR-AC18 | Respect declined administrator confirmation during onboarding |
| ERR-AC19 | Preserve the expected benchmark account population |
| ERR-AC20 | Remove temporary safety testing objects and validate the final environment |

---

## 6. Initial Environment Validation

Before beginning mixed-record testing, the existing laboratory environment was validated.

### 6.1 Active Directory Services

| Service | Status |
|---|---|
| ADWS | Running |
| DNS | Running |
| NTDS | Running |

### 6.2 Existing Employee Population

| Metric | Result |
|---|---:|
| Expected benchmark accounts | 18 |
| Retrieved benchmark accounts | 18 |
| Enabled accounts | 0 |
| Disabled accounts | 18 |
| Original offboarding snapshot exists | True |

The existing benchmark accounts consisted of nine manually processed employees and nine automatically processed employees.

All 18 accounts remained present and disabled following completion of the original lifecycle benchmarks.

---

## 7. Mixed-Record Onboarding Testing

### 7.1 Test Dataset

The onboarding error dataset contained five requests designed to evaluate invalid input handling, duplicate detection, and continued processing.

| Employee ID | Username | Department | Test Scenario | Expected Outcome |
|---|---|---|---|---|
| EMP019 | twilson | Finance | Invalid department | Rejected |
| EMP020 | Missing | IT | Missing username | Rejected |
| EMP021 | ctaylor | HR | Missing job title | Rejected |
| EMP001 | jmitchell | IT | Existing employee account | Skipped |
| EMP022 | landerson | Sales | Valid employee request | Success |

Only EMP022 represented a valid new employee account creation request.

### 7.2 Onboarding WhatIf Execution

The onboarding script was initially executed using the WhatIf parameter.

```powershell
$OnboardingErrorPreview = .\scripts\Invoke-EmployeeOnboarding.ps1 `
    -CsvPath ".\data\employees-onboarding-errors.csv" `
    -WhatIf -Verbose
```

#### Individual Results

| Employee ID | Expected | Actual | Result |
|---|---|---|---|
| EMP019 | Rejected | Rejected | Passed |
| EMP020 | Rejected | Rejected | Passed |
| EMP021 | Rejected | Rejected | Passed |
| EMP001 | Skipped | Skipped | Passed |
| EMP022 | Preview | Preview | Passed |

#### Execution Summary

| Metric | Result |
|---|---:|
| Total records | 5 |
| Successful accounts | 0 |
| Rejected accounts | 3 |
| Skipped accounts | 1 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 1 |
| Declined accounts | 0 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | N/A |
| Elapsed time | 0.88 seconds |
| Average processing time | 0.18 seconds |
| Expected outcomes achieved | 5/5 |
| Test outcome accuracy | 100% |

The script correctly identified all invalid and duplicate requests while previewing the valid employee account creation.

Evidence:

[26-onboarding-mixed-record-whatif-execution.png](../screenshots/03-automation-development/26-onboarding-mixed-record-whatif-execution.png)

### 7.3 Independent WhatIf Verification

Active Directory was independently queried following preview execution.

| Validation | Expected | Actual | Result |
|---|---:|---:|---|
| Employee accounts | 18 | 18 | Passed |
| Enabled employee accounts | 0 | 0 | Passed |
| Disabled employee accounts | 18 | 18 | Passed |
| Unexpected employee accounts | 0 | 0 | Passed |

No additional employee accounts were identified following preview execution.

The expected employee population and enabled states were preserved.

Evidence:

[27-onboarding-mixed-record-whatif-verification.png](../screenshots/03-automation-development/27-onboarding-mixed-record-whatif-verification.png)

### 7.4 Live Mixed-Record Onboarding Execution

Following successful preview validation, the onboarding script was executed without WhatIf.

```powershell
$OnboardingErrorResults = .\scripts\Invoke-EmployeeOnboarding.ps1 `
    -CsvPath ".\data\employees-onboarding-errors.csv"
```

#### Individual Results

| Employee ID | Expected | Actual | Result |
|---|---|---|---|
| EMP019 | Rejected | Rejected | Passed |
| EMP020 | Rejected | Rejected | Passed |
| EMP021 | Rejected | Rejected | Passed |
| EMP001 | Skipped | Skipped | Passed |
| EMP022 | Success | Success | Passed |

#### Execution Summary

| Metric | Result |
|---|---:|
| Total records | 5 |
| Successful accounts | 1 |
| Rejected accounts | 3 |
| Skipped accounts | 1 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 0 |
| Attempted accounts | 1 |
| Total attribute checks | 11 |
| Passed attribute checks | 11 |
| Employee accuracy | 100% |
| Attribute accuracy | 100% |
| Batch completion | 20% |
| Elapsed time | 18.97 seconds |
| Average processing time | 3.79 seconds |
| Expected outcomes achieved | 5/5 |
| Test outcome accuracy | 100% |

The 20% batch completion rate was expected because only one of the five requests represented a valid account creation operation.

Rejecting or skipping the remaining four requests represented correct script behavior rather than unsuccessful testing.

Evidence:

[28-onboarding-mixed-record-execution.png](../screenshots/03-automation-development/28-onboarding-mixed-record-execution.png)

### 7.5 Independent Employee Configuration Verification

The valid employee record was extracted into a temporary verification CSV.

The existing independent onboarding verification script was then executed against EMP022.

```powershell
Import-Csv ".\data\employees-onboarding-errors.csv" |
    Where-Object { $_.EmployeeID -eq "EMP022" } |
    Export-Csv `
        -Path ".\logs\mixed-onboarding-valid-employee.csv" `
        -NoTypeInformation `
        -Encoding UTF8

$MixedOnboardingVerification = .\testing\Test-EmployeeOnboarding.ps1 `
    -CsvPath ".\logs\mixed-onboarding-valid-employee.csv"
```

#### Expected Employee Configuration

| Attribute | Expected Value |
|---|---|
| Employee ID | EMP022 |
| First name | Laura |
| Last name | Anderson |
| Display name | Laura Anderson |
| Username | landerson |
| User principal name | landerson@corp.example.test |
| Department | Sales |
| Job title | Sales Representative |
| Enabled | True |
| Password change required | True |
| Organizational unit | Sales |

#### Independent Verification Results

| Metric | Result |
|---|---:|
| Expected employees | 1 |
| Verified employees | 1 |
| Failed employees | 0 |
| Missing employees | 0 |
| Verification errors | 0 |
| Total expected checks | 11 |
| Total passed checks | 11 |
| Employee accuracy | 100% |
| Attribute accuracy | 100% |
| Overall status | Passed |

All 11 employee configuration checks passed.

Evidence:

[29-onboarding-mixed-record-independent-verification.png](../screenshots/03-automation-development/29-onboarding-mixed-record-independent-verification.png)

### 7.6 Employee Account Preservation

The employee population was independently queried following live onboarding execution.

| Validation | Expected | Actual | Result |
|---|---:|---:|---|
| Total employee accounts | 19 | 19 | Passed |
| Original benchmark accounts | 18 | 18 | Passed |
| Disabled benchmark accounts | 18 | 18 | Passed |
| Rejected accounts found | 0 | 0 | Passed |
| Valid new accounts enabled | 1 | 1 | Passed |
| Total enabled employees | 1 | 1 | Passed |
| Total disabled employees | 18 | 18 | Passed |

The valid employee account was created successfully, none of the rejected employee accounts were identified, and all original benchmark accounts remained disabled.

This validation established account presence and enabled states rather than full attribute preservation of every benchmark account.

Evidence:

[30-onboarding-mixed-record-account-preservation.png](../screenshots/03-automation-development/30-onboarding-mixed-record-account-preservation.png)

### 7.7 Onboarding Test Conclusion

Mixed-record onboarding testing passed.

The onboarding automation correctly rejected invalid records, skipped an existing account, continued processing subsequent requests, and created the valid employee with the expected configuration.

---

## 8. Mixed-Record Offboarding Testing

### 8.1 Test Dataset

The offboarding error dataset contained five requests designed to evaluate account lookup, required field validation, identity matching, already-disabled account handling, and continued processing.

| Employee ID | Username | Test Scenario | Expected Outcome |
|---|---|---|---|
| EMP999 | nonexistent | Account does not exist | Rejected |
| EMP002 | Missing | Missing username | Rejected |
| EMP999 | sbennett | Employee ID mismatch | Rejected |
| EMP001 | jmitchell | Already-disabled account | Skipped |
| EMP022 | landerson | Valid active employee | Success |

Only EMP022 represented a valid active employee deactivation request.

### 8.2 Pre-Offboarding Configuration Snapshot

Before executing mixed-record offboarding, a separate configuration snapshot was captured for EMP022.

The snapshot was saved locally as:

```text
C:\ADLifecycle\logs\mixed-pre-offboarding-configuration.xml
```

The original benchmark configuration snapshot was retained separately.

#### Snapshot Validation

| Metric | Result |
|---|---|
| Mixed-record snapshot exists | True |
| Snapshot accounts | 1 |
| Employee ID | EMP022 |
| Username | landerson |
| Enabled | True |
| Original benchmark snapshot exists | True |

The snapshot provided a pre-deactivation reference for independent configuration preservation testing.

### 8.3 Offboarding WhatIf Execution

The offboarding script was executed using the WhatIf parameter.

```powershell
$OffboardingErrorPreview = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding-errors.csv" `
    -WhatIf -Verbose
```

#### Individual Results

| Test Scenario | Expected | Actual | Result |
|---|---|---|---|
| Nonexistent account | Rejected | Rejected | Passed |
| Missing username | Rejected | Rejected | Passed |
| Employee ID mismatch | Rejected | Rejected | Passed |
| Already-disabled account | Skipped | Skipped | Passed |
| Valid active employee | Preview | Preview | Passed |

#### Execution Summary

| Metric | Result |
|---|---:|
| Total requests | 5 |
| Successful accounts | 0 |
| Rejected accounts | 3 |
| Skipped accounts | 1 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 1 |
| Declined accounts | 0 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | N/A |
| Elapsed time | 0.80 seconds |
| Average processing time | 0.16 seconds |
| Expected outcomes achieved | 5/5 |
| Test outcome accuracy | 100% |

The script correctly rejected the request targeting sbennett because the supplied employee identifier did not match the existing account.

Evidence:

[31-offboarding-mixed-record-whatif-execution.png](../screenshots/03-automation-development/31-offboarding-mixed-record-whatif-execution.png)

### 8.4 Independent WhatIf Verification

Active Directory was independently queried following preview execution.

| Validation | Expected | Actual | Result |
|---|---|---|---|
| Employee accounts | 19 | 19 | Passed |
| Benchmark accounts | 18 | 18 | Passed |
| Disabled benchmark accounts | 18 | 18 | Passed |
| Mixed employee ID | EMP022 | EMP022 | Passed |
| Mixed employee username | landerson | landerson | Passed |
| Mixed employee enabled | True | True | Passed |
| Total enabled employees | 1 | 1 | Passed |
| Total disabled employees | 18 | 18 | Passed |

The preview preserved the expected account population and enabled states.

Evidence:

[32-offboarding-mixed-record-whatif-verification.png](../screenshots/03-automation-development/32-offboarding-mixed-record-whatif-verification.png)

### 8.5 Live Mixed-Record Offboarding Execution

Following successful preview validation, the offboarding script was executed without WhatIf.

```powershell
$OffboardingErrorResults = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding-errors.csv"
```

#### Individual Results

| Test Scenario | Expected | Actual | Result |
|---|---|---|---|
| Nonexistent account | Rejected | Rejected | Passed |
| Missing username | Rejected | Rejected | Passed |
| Employee ID mismatch | Rejected | Rejected | Passed |
| Already-disabled account | Skipped | Skipped | Passed |
| Valid active employee | Success | Success | Passed |

#### Execution Summary

| Metric | Result |
|---|---:|
| Total requests | 5 |
| Successful accounts | 1 |
| Rejected accounts | 3 |
| Skipped accounts | 1 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 0 |
| Attempted accounts | 1 |
| Total attribute checks | 15 |
| Passed attribute checks | 15 |
| Employee accuracy | 100% |
| Attribute accuracy | 100% |
| Batch completion | 20% |
| Elapsed time | 0.31 seconds |
| Average processing time | 0.06 seconds |
| Expected outcomes achieved | 5/5 |
| Test outcome accuracy | 100% |

The script successfully rejected invalid requests, skipped an already-disabled account, and continued processing the valid employee deactivation request.

Evidence:

[33-offboarding-mixed-record-execution.png](../screenshots/03-automation-development/33-offboarding-mixed-record-execution.png)

### 8.6 Independent Configuration Verification

The valid employee request was extracted into a temporary CSV and evaluated using the independent offboarding verification script.

```powershell
Import-Csv ".\data\employees-offboarding-errors.csv" |
    Where-Object {
        $_.EmployeeID -eq "EMP022" -and
        $_.Username -eq "landerson"
    } |
    Export-Csv `
        -Path ".\logs\mixed-offboarding-valid-employee.csv" `
        -NoTypeInformation `
        -Encoding UTF8

$MixedOffboardingVerification = .\testing\Test-EmployeeOffboarding.ps1 `
    -CsvPath ".\logs\mixed-offboarding-valid-employee.csv" `
    -SnapshotPath ".\logs\mixed-pre-offboarding-configuration.xml"
```

#### Independent Verification Results

| Metric | Result |
|---|---:|
| Expected accounts | 1 |
| Verified accounts | 1 |
| Existing accounts | 1 |
| Missing accounts | 0 |
| Unknown accounts | 0 |
| Enabled accounts | 0 |
| Disabled accounts | 1 |
| Passed accounts | 1 |
| Failed accounts | 0 |
| Total configuration checks | 15 |
| Passed configuration checks | 15 |
| Employee accuracy | 100% |
| Configuration accuracy | 100% |
| Overall status | Passed |

The independent verification confirmed that EMP022 was disabled and that the remaining 14 checked configuration properties were preserved.

Evidence:

[34-offboarding-mixed-record-independent-verification.png](../screenshots/03-automation-development/34-offboarding-mixed-record-independent-verification.png)

### 8.7 Employee Account Preservation

Following mixed-record offboarding, the employee population was independently queried.

| Validation | Expected | Actual | Result |
|---|---|---|---|
| Total employee accounts | 19 | 19 | Passed |
| Original benchmark accounts | 18 | 18 | Passed |
| Disabled benchmark accounts | 18 | 18 | Passed |
| Rejected accounts found | 0 | 0 | Passed |
| Mixed employee ID | EMP022 | EMP022 | Passed |
| Mixed employee username | landerson | landerson | Passed |
| Mixed employee enabled | False | False | Passed |
| Total enabled employees | 0 | 0 | Passed |
| Total disabled employees | 19 | 19 | Passed |
| Original snapshot exists | True | True | Passed |
| Mixed snapshot exists | True | True | Passed |

All 19 expected employee accounts remained present and disabled.

Evidence:

[35-offboarding-mixed-record-account-preservation.png](../screenshots/03-automation-development/35-offboarding-mixed-record-account-preservation.png)

### 8.8 Offboarding Test Conclusion

Mixed-record offboarding testing passed.

The offboarding automation correctly handled invalid requests, employee identity mismatches, and already-disabled accounts while successfully processing the valid employee request.

Independent verification confirmed correct deactivation and preservation of the checked employee configuration properties.

---

## 9. Unauthorized Organizational Unit Safeguard Testing

### 9.1 Purpose

The offboarding automation includes an application-level restriction that limits employee account deactivation to accounts directly located within the authorized IT, HR, and Sales organizational units.

A dedicated temporary organizational unit and fictional employee account were used to validate this restriction.

This test supported the existing operational safety and account accuracy objectives without introducing a new production feature.

### 9.2 Temporary Testing Environment

| Attribute | Configuration |
|---|---|
| Temporary OU | SafetyTesting |
| Protected from accidental deletion | True |
| Employee ID | EMP023 |
| Username | safetytest |
| Display name | Safety Test |
| Department | IT |
| Job title | Safety Validation Account |
| Enabled | True |
| Account location | OU=SafetyTesting,DC=corp,DC=example,DC=test |

The employee was intentionally assigned a valid IT department while residing outside the authorized employee OUs.

This isolated organizational unit placement as the condition being evaluated.

During test preparation, password policy validation required correction before the temporary account could be enabled. The account was successfully enabled before safeguard testing began.

No domain password policy changes were made.

Evidence:

[36-offboarding-unauthorized-ou-test-account.png](../screenshots/03-automation-development/36-offboarding-unauthorized-ou-test-account.png)

### 9.3 Unauthorized OU Execution

A temporary single-record CSV was generated locally.

```powershell
[PSCustomObject]@{
    EmployeeID = "EMP023"
    Username = "safetytest"
    Reason = "Unauthorized OU Safeguard Test"
} | Export-Csv `
    -Path ".\logs\unauthorized-ou-test.csv" `
    -NoTypeInformation `
    -Encoding UTF8
```

The offboarding script was executed without WhatIf.

```powershell
$UnauthorizedOUResults = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\logs\unauthorized-ou-test.csv" `
    -Verbose
```

#### Observed Rejection Message

```text
[Rejected] safetytest - Account is outside the authorized employee OUs.
```

#### Execution Summary

| Metric | Result |
|---|---:|
| Total requests | 1 |
| Successful accounts | 0 |
| Rejected accounts | 1 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | 0% |
| Elapsed time | 0.72 seconds |
| Expected outcomes achieved | 1/1 |

Evidence:

[37-offboarding-unauthorized-ou-rejection.png](../screenshots/03-automation-development/37-offboarding-unauthorized-ou-rejection.png)

### 9.4 Independent Safeguard Verification

| Validation | Expected | Actual | Result |
|---|---|---|---|
| Employee ID | EMP023 | EMP023 | Passed |
| Username | safetytest | safetytest | Passed |
| Department | IT | IT | Passed |
| Account exists | True | True | Passed |
| Account enabled | True | True | Passed |
| Original OU preserved | True | True | Passed |

The temporary account remained enabled and in its original organizational unit.

Evidence:

[38-offboarding-unauthorized-ou-independent-verification.png](../screenshots/03-automation-development/38-offboarding-unauthorized-ou-independent-verification.png)

### 9.5 Safeguard Conclusion

Unauthorized organizational unit testing passed.

The script correctly rejected an otherwise valid employee request because the target account was outside the authorized employee OUs.

This result validates the tested application-level OU restriction.

It does not establish that Active Directory permissions independently prevent administrators from modifying accounts outside those OUs. It also does not independently exercise the later modification-stage OU recheck under concurrent directory changes.

---

## 10. Explicit Offboarding Confirmation Testing

### 10.1 Test Preparation

The existing temporary safety account was moved into the authorized IT organizational unit.

| Attribute | Configuration |
|---|---|
| Employee ID | EMP023 |
| Username | safetytest |
| Enabled | True |
| Organizational unit | IT |

The temporary account was reused to avoid introducing unnecessary additional test accounts.

### 10.2 Confirmation Execution

The offboarding script was executed using the Confirm parameter.

```powershell
$OffboardingConfirmationResults = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\logs\unauthorized-ou-test.csv" `
    -Confirm -Verbose
```

The administrator selected No when prompted to approve the account deactivation.

#### Observed Result

```text
[Declined] safetytest - Account deactivation was declined.
```

#### Execution Summary

| Metric | Result |
|---|---:|
| Total requests | 1 |
| Successful accounts | 0 |
| Rejected accounts | 0 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 1 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | 0% |
| Elapsed time | 26.26 seconds |

The recorded execution time included administrator response time and was excluded from the original performance benchmark.

Evidence:

[39-offboarding-explicit-confirmation-declined.png](../screenshots/03-automation-development/39-offboarding-explicit-confirmation-declined.png)

### 10.3 Independent Confirmation Verification

| Validation | Expected | Actual | Result |
|---|---|---|---|
| Employee ID | EMP023 | EMP023 | Passed |
| Username | safetytest | safetytest | Passed |
| Department | IT | IT | Passed |
| Account exists | True | True | Passed |
| Account enabled | True | True | Passed |
| Authorized OU preserved | True | True | Passed |

The administrator's declined confirmation prevented the proposed account deactivation.

Evidence:

[40-offboarding-explicit-confirmation-verification.png](../screenshots/03-automation-development/40-offboarding-explicit-confirmation-verification.png)

### 10.4 Confirmation Conclusion

Explicit offboarding confirmation testing passed.

The script respected the administrator's decision to decline the proposed account modification.

---

## 11. Explicit Onboarding Confirmation Testing

### 11.1 Temporary Employee Request

A fictional employee record was generated locally for confirmation testing.

| Attribute | Value |
|---|---|
| Employee ID | EMP024 |
| First name | Confirmation |
| Last name | Test |
| Username | confirmtest |
| Department | IT |
| Job title | Validation Account |

The account was not intended to be created.

### 11.2 Confirmation Execution

```powershell
$OnboardingConfirmationResults = .\scripts\Invoke-EmployeeOnboarding.ps1 `
    -CsvPath ".\logs\onboarding-confirmation-test.csv" `
    -Confirm -Verbose
```

The administrator selected No when prompted to approve account creation.

#### Observed Result

```text
Account creation was declined.
```

#### Execution Summary

| Metric | Result |
|---|---:|
| Total records | 1 |
| Successful accounts | 0 |
| Rejected accounts | 0 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 1 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | 0% |
| Elapsed time | 21.93 seconds |

The recorded execution time included administrator response time and was excluded from the original performance benchmark.

Evidence:

[41-onboarding-explicit-confirmation-declined.png](../screenshots/03-automation-development/41-onboarding-explicit-confirmation-declined.png)

### 11.3 Independent Confirmation Verification

| Validation | Expected | Actual | Result |
|---|---:|---:|---|
| Employee accounts | 20 | 20 | Passed |
| Declined accounts found | 0 | 0 | Passed |
| Enabled accounts | 1 | 1 | Passed |
| Disabled accounts | 19 | 19 | Passed |

The temporary EMP023 safety account accounted for the single enabled employee.

No EMP024 account or confirmtest username was identified following the declined confirmation.

Evidence:

[42-onboarding-explicit-confirmation-verification.png](../screenshots/03-automation-development/42-onboarding-explicit-confirmation-verification.png)

### 11.4 Confirmation Conclusion

Explicit onboarding confirmation testing passed.

The script respected the administrator's decision to decline account creation.

---

## 12. Final Environment Cleanup

Following completion of functional testing, the temporary safety test account and SafetyTesting organizational unit were removed.

Cleanup was performed through separate administrative commands after validating the temporary account's identity and confirming that the temporary OU was empty.

Permanent account deletion was not added to the employee lifecycle automation scripts.

The original 18 benchmark employee accounts and the additional valid mixed-record employee account were retained.

Temporary CSV files, configuration snapshots, and screenshots were retained as testing evidence.

---

## 13. Final Environment Validation

### 13.1 Employee Population

| Validation | Expected | Actual | Result |
|---|---|---|---|
| Employee accounts | 19 | 19 | Passed |
| Enabled employee accounts | 0 | 0 | Passed |
| Disabled employee accounts | 19 | 19 | Passed |
| Temporary accounts found | 0 | 0 | Passed |
| SafetyTesting OU exists | False | False | Passed |
| Original snapshot exists | True | True | Passed |
| Mixed snapshot exists | True | True | Passed |

### 13.2 Final Organizational Units

| Organizational Unit | Status |
|---|---|
| Domain Controllers | Present |
| IT | Present |
| HR | Present |
| Sales | Present |
| SafetyTesting | Removed |

### 13.3 Final Service Validation

| Service | Status |
|---|---|
| ADWS | Running |
| DNS | Running |
| NTDS | Running |

The final inventory confirmed that the expected employee population, required organizational units, and selected Active Directory services remained available following testing and cleanup.

Evidence:

[43-final-lab-environment-validation.png](../screenshots/03-automation-development/43-final-lab-environment-validation.png)

---

## 14. Consolidated Error-Handling Results

### 14.1 Request Outcome Summary

| Test | Requests | Expected Outcomes Achieved | Result |
|---|---:|---:|---|
| Mixed onboarding preview | 5 | 5 | Passed |
| Mixed onboarding execution | 5 | 5 | Passed |
| Mixed offboarding preview | 5 | 5 | Passed |
| Mixed offboarding execution | 5 | 5 | Passed |
| Unauthorized OU rejection | 1 | 1 | Passed |
| Offboarding confirmation decline | 1 | 1 | Passed |
| Onboarding confirmation decline | 1 | 1 | Passed |
| Total | 23 | 23 | Passed |

### 14.2 Outcome Distribution

| Outcome | Count |
|---|---:|
| Rejected | 13 |
| Skipped | 4 |
| Previewed | 2 |
| Successful | 2 |
| Declined | 2 |
| Unexpected failures | 0 |
| Total | 23 |

### 14.3 Test Outcome Accuracy

```text
Test Outcome Accuracy =
(Expected Outcomes Achieved / Total Test Requests) x 100

Test Outcome Accuracy =
(23 / 23) x 100

Test Outcome Accuracy = 100%
```

The 23 requests represent repeated executions across preview, live execution, and safety scenarios.

They do not represent 23 unique employee records or 23 successful account modifications.

### 14.4 Independent Mixed-Record Verification

| Verification | Expected Checks | Passed Checks | Accuracy |
|---|---:|---:|---:|
| Mixed-record onboarding | 11 | 11 | 100% |
| Mixed-record offboarding | 15 | 15 | 100% |
| Total | 26 | 26 | 100% |

All configuration checks associated with the valid mixed-record employee passed independent verification.

---

## 15. Execution Time Summary

| Test | Recorded Execution Time |
|---|---:|
| Mixed onboarding preview | 0.88 seconds |
| Mixed onboarding execution | 18.97 seconds |
| Mixed offboarding preview | 0.80 seconds |
| Mixed offboarding execution | 0.31 seconds |
| Unauthorized OU rejection | 0.72 seconds |
| Offboarding confirmation decline | 26.26 seconds |
| Onboarding confirmation decline | 21.93 seconds |

These measurements describe individual functional and safety test executions.

They are not included in the original comparative performance benchmark because the datasets, expected outcomes, and interaction requirements differ from the standard employee lifecycle benchmark.

---

## 16. Consolidated Lifecycle Accuracy

The following table combines final independent verification results from the standard automated lifecycle benchmark and the valid mixed-record employee.

| Operation | Standard Benchmark | Mixed-Record Test | Final Verified Total |
|---|---:|---:|---:|
| Automated onboarding | 9/9 | 1/1 | 10/10 |
| Automated offboarding | 9/9 | 1/1 | 10/10 |
| Onboarding configuration checks | 99/99 | 11/11 | 110/110 |
| Offboarding configuration checks | 135/135 | 15/15 | 150/150 |
| Total configuration checks | 234/234 | 26/26 | 260/260 |

### Final Verified Accuracy

| Metric | Result |
|---|---:|
| Final automated onboarding accuracy | 100% |
| Final automated offboarding accuracy | 100% |
| Final onboarding attribute accuracy | 100% |
| Final offboarding configuration accuracy | 100% |
| Combined configuration check accuracy | 100% |

The standard onboarding benchmark initially reported nine successful account creations internally. Subsequent independent verification identified one missing employee account.

The affected employee was successfully created during recovery execution, and all nine standard automated onboarding accounts subsequently passed independent verification.

The consolidated accuracy results represent the final verified state following recovery and additional mixed-record testing.

They do not replace or conceal the original independent onboarding result of 8/9 employees.

---

## 17. Relationship to Original Performance Benchmark

The original performance benchmark remains separate from the error-handling and safety tests.

| Operation | Manual Processing Time | Automated Execution Time | Reduction |
|---|---:|---:|---:|
| Onboarding, including recovery execution | 1,148.00 seconds | 54.18 seconds | 95.28% |
| Offboarding | 258.00 seconds | 1.33 seconds | 99.48% |
| Combined lifecycle | 1,406.00 seconds | 55.51 seconds | 96.05% |

The measured automated execution times exceeded the project's target of at least a 50% reduction compared with the recorded manual processing times.

However, the automated measurements excluded independent verification and recovery-related troubleshooting overhead. The manual measurements included final verification.

Consequently, these results demonstrate substantial measured script execution efficiency rather than a strictly equivalent end-to-end workflow comparison.

Additional information is available in:

- [Manual Baseline Results](manual-baseline-results.md)
- [Automated Onboarding Results](automated-onboarding-results.md)
- [Automated Offboarding Results](automated-offboarding-results.md)

---

## 18. Acceptance Criteria Evaluation

| ID | Validation | Result |
|---|---|---|
| ERR-AC01 | Invalid department rejection | Passed |
| ERR-AC02 | Missing onboarding username rejection | Passed |
| ERR-AC03 | Missing job title rejection | Passed |
| ERR-AC04 | Existing account detection | Passed |
| ERR-AC05 | Continued onboarding processing | Passed |
| ERR-AC06 | Onboarding preview state preservation | Passed |
| ERR-AC07 | Independent mixed-record onboarding verification | Passed |
| ERR-AC08 | Nonexistent account rejection | Passed |
| ERR-AC09 | Missing offboarding username rejection | Passed |
| ERR-AC10 | Employee identifier mismatch rejection | Passed |
| ERR-AC11 | Already-disabled account handling | Passed |
| ERR-AC12 | Continued offboarding processing | Passed |
| ERR-AC13 | Offboarding preview state preservation | Passed |
| ERR-AC14 | Independent mixed-record offboarding verification | Passed |
| ERR-AC15 | Unauthorized OU rejection | Passed |
| ERR-AC16 | Unauthorized account state and location preservation | Passed |
| ERR-AC17 | Offboarding confirmation decline | Passed |
| ERR-AC18 | Onboarding confirmation decline | Passed |
| ERR-AC19 | Expected benchmark account population preservation | Passed |
| ERR-AC20 | Temporary object cleanup and final environment validation | Passed |

### Acceptance Summary

| Metric | Result |
|---|---:|
| Total acceptance criteria | 20 |
| Passed | 20 |
| Failed | 0 |
| Pending | 0 |
| Acceptance criteria completion | 100% |

These results apply specifically to the defined error-handling and safety acceptance criteria within the laboratory environment.

---

## 19. Testing Limitations

The following limitations apply to the completed testing:

1. Testing was performed in an isolated, single-domain-controller laboratory rather than a production enterprise environment.

2. The datasets contained a limited number of fictional employee records and do not establish enterprise-scale performance.

3. The unauthorized OU safeguard represents an application-level restriction rather than an independently enforced Active Directory permissions boundary.

4. Concurrent account modifications, replication delays, and multi-domain scenarios were not evaluated.

5. Preview and account population checks validated selected identities, account counts, and enabled states rather than every attribute of every existing employee.

6. Configuration preservation testing evaluated the 15 defined offboarding checks. It did not establish preservation of every possible Active Directory attribute.

7. Group membership verification evaluated direct group memberships rather than all effective, nested, or primary group memberships.

8. Password last-set timestamp verification does not independently prove that password contents remained unchanged.

9. Account deactivation testing did not establish immediate termination of existing authenticated sessions.

10. Explicit confirmation testing validated the declined operation path. Separate confirmation acceptance and Yes to All behavior were not specifically evaluated.

11. The original onboarding discrepancy was successfully recovered, but its underlying cause was not conclusively established.

12. Automated performance measurements excluded independent verification and troubleshooting overhead and therefore do not represent a fully equivalent end-to-end comparison with the manual workflow.

13. Final service validation confirmed that selected services were running at the time of inspection. It does not establish long-term availability or comprehensive domain health.

These limitations do not invalidate the observed functional results but define the boundaries within which the results should be interpreted.

---

## 20. Screenshot Evidence Inventory

All screenshots associated with this testing milestone are located within:

```text
screenshots/03-automation-development/
```

| ID | Screenshot | Purpose |
|---|---|---|
| 26 | [26-onboarding-mixed-record-whatif-execution.png](../screenshots/03-automation-development/26-onboarding-mixed-record-whatif-execution.png) | Mixed onboarding preview |
| 27 | [27-onboarding-mixed-record-whatif-verification.png](../screenshots/03-automation-development/27-onboarding-mixed-record-whatif-verification.png) | Independent onboarding preview validation |
| 28 | [28-onboarding-mixed-record-execution.png](../screenshots/03-automation-development/28-onboarding-mixed-record-execution.png) | Live mixed onboarding |
| 29 | [29-onboarding-mixed-record-independent-verification.png](../screenshots/03-automation-development/29-onboarding-mixed-record-independent-verification.png) | Independent employee configuration verification |
| 30 | [30-onboarding-mixed-record-account-preservation.png](../screenshots/03-automation-development/30-onboarding-mixed-record-account-preservation.png) | Employee population preservation |
| 31 | [31-offboarding-mixed-record-whatif-execution.png](../screenshots/03-automation-development/31-offboarding-mixed-record-whatif-execution.png) | Mixed offboarding preview |
| 32 | [32-offboarding-mixed-record-whatif-verification.png](../screenshots/03-automation-development/32-offboarding-mixed-record-whatif-verification.png) | Independent offboarding preview validation |
| 33 | [33-offboarding-mixed-record-execution.png](../screenshots/03-automation-development/33-offboarding-mixed-record-execution.png) | Live mixed offboarding |
| 34 | [34-offboarding-mixed-record-independent-verification.png](../screenshots/03-automation-development/34-offboarding-mixed-record-independent-verification.png) | Independent configuration preservation verification |
| 35 | [35-offboarding-mixed-record-account-preservation.png](../screenshots/03-automation-development/35-offboarding-mixed-record-account-preservation.png) | Final mixed-record account population |
| 36 | [36-offboarding-unauthorized-ou-test-account.png](../screenshots/03-automation-development/36-offboarding-unauthorized-ou-test-account.png) | Temporary unauthorized OU account |
| 37 | [37-offboarding-unauthorized-ou-rejection.png](../screenshots/03-automation-development/37-offboarding-unauthorized-ou-rejection.png) | Unauthorized OU rejection |
| 38 | [38-offboarding-unauthorized-ou-independent-verification.png](../screenshots/03-automation-development/38-offboarding-unauthorized-ou-independent-verification.png) | Independent safeguard verification |
| 39 | [39-offboarding-explicit-confirmation-declined.png](../screenshots/03-automation-development/39-offboarding-explicit-confirmation-declined.png) | Declined offboarding confirmation |
| 40 | [40-offboarding-explicit-confirmation-verification.png](../screenshots/03-automation-development/40-offboarding-explicit-confirmation-verification.png) | Independent offboarding confirmation verification |
| 41 | [41-onboarding-explicit-confirmation-declined.png](../screenshots/03-automation-development/41-onboarding-explicit-confirmation-declined.png) | Declined onboarding confirmation |
| 42 | [42-onboarding-explicit-confirmation-verification.png](../screenshots/03-automation-development/42-onboarding-explicit-confirmation-verification.png) | Independent onboarding confirmation verification |
| 43 | [43-final-lab-environment-validation.png](../screenshots/03-automation-development/43-final-lab-environment-validation.png) | Final environment validation |

### Evidence Inventory Summary

| Evidence Category | Screenshot Count |
|---|---:|
| Original infrastructure setup | 31 |
| Desktop infrastructure deployment | 17 |
| Automation development and testing | 43 |
| Manual performance baseline | 10 |
| Total project screenshots | 101 |

The final repository inventory confirmed that 43 automation development screenshots and 101 total project screenshots were present.

All 43 listed automation development screenshot files had nonzero file sizes.

---

## 21. Conclusion

The employee lifecycle automation solution successfully completed all planned error-handling and operational safety tests.

Both automation scripts demonstrated the ability to reject invalid requests, skip inappropriate operations, and continue processing valid employee requests.

The offboarding script correctly rejected an employee account outside the authorized organizational units.

Both scripts respected explicit administrator decisions to decline proposed account modifications.

Independent verification confirmed that the valid mixed-record employee was created with the expected configuration and subsequently disabled while preserving the checked configuration properties.

All 23 evaluated request outcomes matched their expected results, and all 20 defined error-handling and safety acceptance criteria passed.

The final laboratory environment contained 19 disabled fictional employee accounts, no temporary safety testing accounts, the required organizational units, and the selected Active Directory services in a running state.

The completed testing supports the project's objectives of improving employee account management efficiency, accuracy, consistency, and operational safety.

No additional automation functionality is required for the planned capstone implementation.

The project will proceed to final documentation consolidation and evaluation.

---

## 22. Revision History

| Version | Date | Author | Description |
|---|---|---|---|
| 1.0.0 | November 29, 2026 | Kyle Sowers | Initial error-handling, safety testing, and final environment validation documentation |

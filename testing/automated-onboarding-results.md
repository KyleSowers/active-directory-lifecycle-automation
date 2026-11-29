
# Automated Employee Onboarding Test Results

## 1. Test Overview

| Item | Description |
|---|---|
| Project | Active Directory Lifecycle Automation |
| Author | Kyle Sowers |
| Test Date | November 29, 2026 |
| Environment | Isolated Active Directory Laboratory |
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| PowerShell Version | 5.1.20348.558 |
| Active Directory Domain | corp.example.test |
| Automation Script | scripts/Invoke-EmployeeOnboarding.ps1 |
| Source Dataset | data/employees-onboarding.csv |
| Test Population | 9 fictional employees |
| Departments | IT, HR, Sales |
| Final Configuration Status | Passed Following Recovery |
| Invalid Input Testing | Pending |

## 2. Test Objectives

The automated onboarding test was conducted to evaluate whether PowerShell-based employee account provisioning could improve operational efficiency, configuration accuracy, and consistency compared with manual Active Directory administration.

The objectives were to:

- Successfully process employee records from a CSV dataset.
- Create Active Directory employee accounts.
- Assign employees to the appropriate departmental organizational units.
- Configure required employee account attributes.
- Enable newly created employee accounts.
- Require password changes at initial logon.
- Prevent duplicate account creation.
- Support non-destructive execution previews.
- Measure automated processing performance.
- Independently verify account configuration accuracy.
- Evaluate recovery capabilities when an expected account is missing.

## 3. Acceptance Criteria

| ID | Acceptance Criterion | Target |
|---|---|---|
| ONB-AC-01 | Employee account creation | 9 of 9 |
| ONB-AC-02 | Employee configuration accuracy | 100% |
| ONB-AC-03 | Attribute verification accuracy | 100% |
| ONB-AC-04 | Processing time reduction | At least 50% |
| ONB-AC-05 | Maximum automated processing time | 574 seconds |
| ONB-AC-06 | Duplicate account prevention | No duplicate accounts created |
| ONB-AC-07 | WhatIf safety validation | No accounts created |
| ONB-AC-08 | Execution failures for valid requests | 0 |
| ONB-AC-09 | Independent account verification | 9 of 9 |
| ONB-AC-10 | Invalid input handling | Expected outcomes for all error test records |

## 4. Test Environment and Deployment Validation

The onboarding script was developed on the physical Windows desktop using Visual Studio Code and deployed to the DC01 virtual machine.

The physical host GitHub repository served as the authoritative source for script development and version control.

The deployment environment used the following directory structure:

```text
C:\ADLifecycle\
├── scripts\
├── data\
└── logs\
```

### 4.1 Deployment Validation Results

| Validation | Expected Result | Actual Result | Status |
|---|---|---|---|
| Domain controller hostname | DC01 | DC01 | Passed |
| PowerShell compatibility | Windows PowerShell 5.1 | 5.1.20348.558 | Passed |
| Script availability | True | True | Passed |
| Script syntax errors | 0 | 0 | Passed |
| Active Directory Web Services | Running | Running | Passed |
| DNS service | Running | Running | Passed |
| Active Directory Domain Services | Running | Running | Passed |
| Employee dataset records | 9 | 9 | Passed |
| Existing benchmark accounts | 0 | 0 | Passed |

### 4.2 Script Integrity Validation

SHA-256 hashing was used to compare the normalized source script content against the deployed script content.

Text line endings were normalized before hashing to account for differences between text editors.

#### Initial Script Hash

```text
A04A205CDC90FCE093A2A6FDF5814CD786CCAC242BE40CB5167B5A78C8B11CC0
```

The source and deployed script hashes matched.

#### Updated Script Hash

Following a reporting correction, the updated script was redeployed and validated.

```text
D1096AB8637694D555D2E8032FC7BB54F1B4A47A271987170567428FE73BC9EA
```

The updated source and deployed script hashes matched.

**Result:** Passed.

## 5. WhatIf Safety Testing

PowerShell ShouldProcess functionality was evaluated using the WhatIf parameter before performing account creation.

### 5.1 Initial WhatIf Test

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Successful account creations | 0 |
| Rejected records | 0 |
| Skipped records | 0 |
| Failed records | 0 |
| Previewed accounts | 9 |
| Attempted account creations | 0 |
| Execution time | 0.94 seconds |
| Independently confirmed existing accounts | 0 |

The initial test demonstrated that the script could process valid employee requests without creating accounts.

**Safety Test Result:** Passed.

### 5.2 Reporting Discrepancy

The initial execution summary did not display the BatchCompletionPercent property.

The batch completion calculation existed within the script but was not included in the summary object.

The source script was corrected to include the missing reporting property.

This correction did not modify the account creation or account verification logic.

### 5.3 WhatIf Retest

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Previewed accounts | 9 |
| Attempted account creations | 0 |
| Execution failures | 0 |
| Syntax errors | 0 |
| BatchCompletionPercent | N/A |
| Execution time | 0.95 seconds |
| Independently confirmed existing accounts | 0 |

**Retest Result:** Passed.

## 6. Manual Onboarding Baseline

The manual onboarding benchmark was conducted using Active Directory Users and Computers.

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Employee accounts created | 9 |
| Total processing time | 1,148 seconds |
| Total processing duration | 19 minutes, 8 seconds |
| Average processing time per employee | 127.56 seconds |
| Original employee record accuracy | 88.89% |
| Account creation completion | 100% |

The original employee record accuracy reflects a previously identified surname and username discrepancy in the manual benchmark.

The manual benchmark results are documented in:

[Manual Baseline Results](manual-baseline-results.md)

## 7. Initial Automated Onboarding Benchmark

### 7.1 Execution Results

| Metric | Actual Result |
|---|---:|
| Total records | 9 |
| Successful accounts | 9 |
| Rejected accounts | 0 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 0 |
| Attempted accounts | 9 |
| Total attribute checks | 99 |
| Passed attribute checks | 99 |
| Employee accuracy | 100% |
| Batch completion | 100% |
| Attribute accuracy | 100% |
| Total processing time | 38.62 seconds |
| Average processing time | 4.29 seconds |

**Initial Script Execution Result:** Passed.

### 7.2 Performance Comparison

| Metric | Manual | Automated |
|---|---:|---:|
| Employees processed | 9 | 9 |
| Processing time | 1,148.00 seconds | 38.62 seconds |
| Average time per employee | 127.56 seconds | 4.29 seconds |
| Account creation completion | 100% | 100% |
| Reported employee accuracy | 88.89% | 100% |

### 7.3 Performance Calculations

**Time Saved**

```text
Manual Time - Automated Time

1,148.00 - 38.62 = 1,109.38 seconds
```

**Percentage Time Reduction**

```text
((Manual Time - Automated Time) / Manual Time) × 100

((1,148.00 - 38.62) / 1,148.00) × 100

= 96.64%
```

**Processing Speed Ratio**

```text
Manual Time / Automated Time

1,148.00 / 38.62

= 29.72
```

The initial automated execution was approximately 29.72 times as fast as the manual benchmark.

The measured processing time reduction exceeded the required 50% improvement.

These initial results represent script-reported execution and verification outcomes. Subsequent independent verification identified an account discrepancy.

## 8. Independent Verification Discrepancy

Following the initial automated onboarding execution, the virtual machine experienced an input integration issue requiring a restart.

Subsequent independent Active Directory verification identified that employee account EMP009 was missing.

### 8.1 Missing Employee Information

| Attribute | Expected Value |
|---|---|
| Employee ID | EMP009 |
| First Name | Robert |
| Last Name | Hayes |
| Username | rhayes |
| Department | Sales |
| Job Title | Sales Associate |

### 8.2 Initial Independent Verification Results

| Metric | Expected | Actual |
|---|---:|---:|
| Employee accounts | 9 | 8 |
| Verified employee records | 9 | 8 |
| Configuration checks confirmed | 99 | 88 |
| Employee configuration accuracy | 100% | 88.89% |

**Independent Verification Result:** Failed.

The initial automated execution had reported successful creation and verification of all nine employee accounts.

However, the ninth account could not be located during subsequent independent verification.

Additional directory searches using the employee ID, username, and employee name did not locate the missing account.

The underlying cause of the missing account was not conclusively established.

The discrepancy was observed following the virtual machine restart, but available evidence was insufficient to establish the restart as the cause.

## 9. Domain Controller Health Validation

Before performing corrective action, targeted domain controller diagnostic tests were executed.

```powershell
dcdiag /test:Advertising /test:Services /test:SysVolCheck /test:NetLogons
```

| Diagnostic Test | Result |
|---|---|
| Connectivity | Passed |
| Advertising | Passed |
| SysVolCheck | Passed |
| NetLogons | Passed |
| Services | Passed |

The diagnostic results confirmed that the tested domain controller functions were operational at the time of validation.

These results did not establish the cause of the missing account or guarantee long-term system stability.

## 10. Automated Recovery and Duplicate Prevention

The original onboarding dataset was reused to evaluate whether the automation could recover the missing employee account without creating duplicate accounts.

No changes to the onboarding dataset were required.

### 10.1 Recovery Preview

The onboarding script was executed using WhatIf.

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Records processed | 9 | 9 | Passed |
| Existing accounts skipped | 8 | 8 | Passed |
| Missing accounts previewed | 1 | 1 | Passed |
| Attempted account creations | 0 | 0 | Passed |
| Execution failures | 0 | 0 | Passed |
| Execution time | N/A | 1.37 seconds | Recorded |

The recovery preview identified EMP009 as the only employee requiring account creation.

### 10.2 Live Recovery Execution

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Total records | 9 | 9 | Passed |
| Successful account creations | 1 | 1 | Passed |
| Existing accounts skipped | 8 | 8 | Passed |
| Rejected accounts | 0 | 0 | Passed |
| Failed accounts | 0 | 0 | Passed |
| Verification failures | 0 | 0 | Passed |
| Attempted account creations | 1 | 1 | Passed |
| Total attribute checks | 11 | 11 | Passed |
| Passed attribute checks | 11 | 11 | Passed |
| Employee accuracy | 100% | 100% | Passed |
| Batch completion | 11.11% | 11.11% | Passed |
| Attribute accuracy | 100% | 100% | Passed |
| Recovery execution time | N/A | 15.56 seconds | Recorded |

The batch completion percentage of 11.11% was expected because only one of the nine submitted records required account creation.

The remaining eight employee records were intentionally skipped because their accounts already existed.

The recovery execution demonstrated successful duplicate detection and selective account provisioning.

**Recovery Execution Result:** Passed.

## 11. Final Independent Account Verification

Following recovery, all nine employee accounts were independently compared against the original onboarding dataset.

### 11.1 Verification Attributes

Each employee account was evaluated against eleven configuration requirements:

1. Employee ID
2. First name
3. Last name
4. Display name
5. Security Account Manager account name
6. User principal name
7. Department
8. Job title
9. Enabled account status
10. Required password change at initial logon
11. Organizational unit placement

### 11.2 Employee Verification Results

| Employee ID | Username | Department | Passed Checks | Total Checks | Status |
|---|---|---|---:|---:|---|
| EMP001 | jmitchell | IT | 11 | 11 | Passed |
| EMP002 | sbennett | IT | 11 | 11 | Passed |
| EMP003 | mreed | IT | 11 | 11 | Passed |
| EMP004 | ecarter | HR | 11 | 11 | Passed |
| EMP005 | dbrooks | HR | 11 | 11 | Passed |
| EMP006 | jmorgan | HR | 11 | 11 | Passed |
| EMP007 | dturner | Sales | 11 | 11 | Passed |
| EMP008 | acollins | Sales | 11 | 11 | Passed |
| EMP009 | rhayes | Sales | 11 | 11 | Passed |
| **Total** | | | **99** | **99** | **Passed** |

### 11.3 Final Verification Summary

| Metric | Result |
|---|---:|
| Expected employees | 9 |
| Independently verified employees | 9 |
| Passed attribute checks | 99 |
| Total attribute checks | 99 |
| Employee configuration accuracy | 100% |
| Attribute configuration accuracy | 100% |

**Final Independent Verification Result:** Passed.

## 12. Recovery-Adjusted Execution Performance

The initial automated execution time and recovery execution time were combined to provide an additional performance comparison.

| Processing Activity | Duration |
|---|---:|
| Initial automated onboarding execution | 38.62 seconds |
| Automated recovery execution | 15.56 seconds |
| Combined automated execution time | 54.18 seconds |
| Manual onboarding baseline | 1,148.00 seconds |

### 12.1 Combined Execution Time Saved

```text
1,148.00 - 54.18 = 1,093.82 seconds
```

### 12.2 Combined Execution Time Reduction

```text
((1,148.00 - 54.18) / 1,148.00) × 100

= 95.28%
```

The combined script execution time remained below the maximum performance target of 574 seconds.

This calculation represents combined automation execution time only.

It excludes the virtual machine interruption, restart, troubleshooting, diagnostic testing, recovery preview, and independent verification.

Therefore, the combined execution time must not be interpreted as the complete end-to-end recovery duration.

## 13. Acceptance Criteria Evaluation

| ID | Acceptance Criterion | Actual Result | Status |
|---|---|---|---|
| ONB-AC-01 | Create nine employee accounts | 9 of 9 following recovery | Passed on Retest |
| ONB-AC-02 | Achieve 100% employee accuracy | 100% following recovery | Passed on Retest |
| ONB-AC-03 | Achieve 100% attribute accuracy | 99 of 99 following recovery | Passed on Retest |
| ONB-AC-04 | Reduce processing time by at least 50% | 96.64% initial execution; 95.28% combined execution | Passed for Measured Execution Time |
| ONB-AC-05 | Complete automated processing within 574 seconds | 38.62 seconds initial; 54.18 seconds combined | Passed for Measured Execution Time |
| ONB-AC-06 | Prevent duplicate account creation | Eight existing accounts skipped during recovery | Passed |
| ONB-AC-07 | Prevent account creation during WhatIf | Zero accounts created during initial safety testing | Passed |
| ONB-AC-08 | Produce zero execution failures for valid requests | Zero reported execution failures | Passed |
| ONB-AC-09 | Independently verify all employee accounts | Nine of nine following recovery | Passed on Retest |
| ONB-AC-10 | Handle invalid input records correctly | Testing deferred | Pending |

## 14. Test Evidence

Supporting screenshots are maintained in:

[Automation Development Evidence](../screenshots/03-automation-development/)

| Evidence | Filename |
|---|---|
| Source script syntax validation | 03-onboarding-script-syntax-validation.png |
| Deployment validation | 04-onboarding-deployment-validation.png |
| Initial WhatIf execution | 05-onboarding-whatif-execution.png |
| WhatIf independent verification | 06-onboarding-whatif-verification.png |
| WhatIf reporting correction retest | 07-onboarding-whatif-retest.png |
| Initial automated benchmark | 08-onboarding-benchmark-execution.png |
| Initial account verification, part 1 | 09-onboarding-account-verification-part1.png |
| Initial account verification, part 2 | 10-onboarding-account-verification-part2.png |
| Initial account verification, part 3 | 11-onboarding-account-verification-part3.png |
| Post-restart account discrepancy | 12-onboarding-post-restart-discrepancy.png |
| Recovery preview | 13-onboarding-recovery-preview.png |
| Recovery execution | 14-onboarding-recovery-execution.png |
| Final independent verification | 15-onboarding-final-independent-verification.png |

## 15. Testing Limitations

The following limitations apply to the automated onboarding benchmark:

- Testing was conducted in an isolated laboratory environment.
- The benchmark consisted of nine fictional employee accounts.
- The results represent a limited test population rather than production-scale testing.
- The manual and automated benchmarks used separate employee datasets with equivalent departmental distributions.
- Automated execution timing included environment validation, CSV processing, password entry, account creation, and internal verification.
- Independent verification and troubleshooting were excluded from the automated execution timer.
- A shared temporary password was used as a laboratory simplification.
- Production environments should use individually generated temporary credentials and approved credential delivery procedures.
- Password change requirements were verified through Active Directory attributes rather than interactive employee authentication.
- The cause of the missing employee account was not conclusively established.
- Long-term account persistence and infrastructure stability have not yet been established.
- Invalid input handling and mixed-record error testing remain pending.
- Performance results should not be interpreted as guaranteed production improvements.

## 16. Conclusion

The automated employee onboarding script demonstrated substantial improvements in measured processing efficiency compared with manual Active Directory account provisioning.

The initial automated execution processed nine employee records in 38.62 seconds, representing a 96.64% reduction in processing time compared with the manual baseline of 1,148 seconds.

Although the initial script execution reported complete success, subsequent independent verification identified one missing employee account.

The automation was successfully reused to recover the missing account while preventing duplicate creation of the eight existing accounts.

The combined initial and recovery execution time was 54.18 seconds, representing a 95.28% reduction compared with the manual benchmark.

Final independent verification confirmed that all nine employee accounts satisfied all 99 required configuration checks, resulting in 100% verified employee and attribute configuration accuracy.

The testing process demonstrated the importance of independent validation, duplicate prevention, corrective action, and transparent reporting of initial and subsequent test results.

The valid-record onboarding functionality and recovery scenario have been successfully demonstrated. Invalid input testing remains pending and will be conducted after the standard automated offboarding benchmark.

The nine verified employee accounts will be retained for the automated offboarding benchmark.

**Final Valid-Record Onboarding Status: Passed Following Recovery.**


## 17. Reusable Independent Verification Script Validation

Following the successful recovery and independent verification of all nine employee accounts, the verification logic was developed into a reusable PowerShell testing script.

### 17.1 Verification Script Information

| Item | Description |
|---|---|
| Script | testing/Test-EmployeeOnboarding.ps1 |
| Version | 1.0.0 |
| Validation Date | November 29, 2026 |
| Execution Environment | DC01 |
| Source Dataset | data/employees-onboarding.csv |
| Operation Type | Read-only |
| PowerShell Compatibility | Windows PowerShell 5.1 |

### 17.2 Verification Script Capabilities

- Parameterized CSV dataset selection.
- Active Directory domain validation.
- Required CSV column validation.
- Incomplete employee record detection.
- Duplicate employee identifier detection.
- Independent account configuration verification.
- Missing account detection.
- Directory query exception handling.
- Dynamic attribute check calculations.
- Failed attribute reporting.
- Structured verification results.
- Employee and attribute accuracy calculations.

### 17.3 Validation Results

| Validation | Expected | Actual | Status |
|---|---|---|---|
| Source script syntax errors | 0 | 0 | Passed |
| Deployed script availability | True | True | Passed |
| Expected employees | 9 | 9 | Passed |
| Verified employees | 9 | 9 | Passed |
| Failed employees | 0 | 0 | Passed |
| Missing employees | 0 | 0 | Passed |
| Verification errors | 0 | 0 | Passed |
| Expected attribute checks | 99 | 99 | Passed |
| Passed attribute checks | 99 | 99 | Passed |
| Employee accuracy | 100% | 100% | Passed |
| Attribute accuracy | 100% | 100% | Passed |
| Overall verification status | Passed | Passed | Passed |

### 17.4 Supporting Evidence

[Reusable Verification Script](Test-EmployeeOnboarding.ps1)

[Reusable Verification Execution Screenshot](../screenshots/03-automation-development/16-onboarding-reusable-verification-execution.png)

### 17.5 Validation Conclusion

The reusable independent verification script successfully confirmed that all nine automated employee accounts continued to satisfy all eleven required configuration checks.

The results demonstrate repeatable configuration validation independently of the employee onboarding automation.

The verification script performed read-only operations and did not modify employee account configurations.

The deployed script was functionally validated but was not independently hash-verified against the source file.

The successful execution validates the standard employee dataset scenario. Additional negative-path testing of the verification script has not been performed.

All nine employee accounts remain enabled and available for the upcoming automated offboarding benchmark.

**Reusable Independent Verification Status: Passed.**
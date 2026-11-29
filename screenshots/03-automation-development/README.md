
# Automation Development Evidence

## 1. Overview

This directory contains supporting screenshot evidence for the employee lifecycle automation development phase of the Active Directory Lifecycle Automation project.

The screenshots document dataset preparation, PowerShell script validation, deployment, safety testing, performance benchmarking, independent verification, discrepancy identification, corrective action, and repeatable configuration testing.

| Item | Description |
|---|---|
| Project | Active Directory Lifecycle Automation |
| Author | Kyle Sowers |
| SDLC Phase | Development |
| Evidence Date | November 29, 2026 |
| Development Environment | Visual Studio Code |
| Execution Environment | DC01 |
| Operating System | Windows Server 2022 |
| Active Directory Domain | corp.example.test |
| Total Screenshots | 16 |

## 2. Employee Dataset Preparation

| ID | Screenshot | Description |
|---|---|---|
| 01 | [Employee Dataset Inventory](01-employee-dataset-inventory.png) | Documents the six CSV datasets prepared for manual benchmarking, automated processing, and error handling tests. |
| 02 | [Employee Dataset Integrity Validation](02-employee-dataset-integrity-validation.png) | Documents initial dataset validation, including employee identifiers, departmental distribution, required attributes, and matching offboarding records. |

The initial dataset validation was completed before the subsequent manual benchmark dataset correction documented in the implementation journal.

## 3. Onboarding Script Development and Deployment

| ID | Screenshot | Description |
|---|---|---|
| 03 | [Onboarding Script Syntax Validation](03-onboarding-script-syntax-validation.png) | Confirms that the onboarding PowerShell script passed source syntax validation with zero detected syntax errors. |
| 04 | [Onboarding Deployment Validation](04-onboarding-deployment-validation.png) | Documents deployment readiness, PowerShell compatibility, Active Directory service availability, dataset availability, and the absence of existing automated benchmark accounts. |

## 4. WhatIf Safety Testing

| ID | Screenshot | Description |
|---|---|---|
| 05 | [Initial WhatIf Execution](05-onboarding-whatif-execution.png) | Documents the initial non-destructive execution preview for nine employee records. |
| 06 | [WhatIf Independent Verification](06-onboarding-whatif-verification.png) | Confirms that no automated benchmark accounts were created during the initial preview. |
| 07 | [WhatIf Retest](07-onboarding-whatif-retest.png) | Documents successful safety retesting following correction of the missing batch completion reporting property. |

### Safety Testing Results

| Metric | Result |
|---|---:|
| Employee records previewed | 9 |
| Attempted account creations | 0 |
| Accounts created | 0 |
| Initial preview duration | 0.94 seconds |
| Retest duration | 0.95 seconds |
| Safety validation | Passed |

## 5. Automated Onboarding Benchmark

| ID | Screenshot | Description |
|---|---|---|
| 08 | [Automated Onboarding Benchmark Execution](08-onboarding-benchmark-execution.png) | Documents the initial automated onboarding execution, processing duration, account creation results, and script-reported configuration accuracy. |
| 09 | [Account Verification Part 1](09-onboarding-account-verification-part1.png) | Provides supporting employee account configuration verification evidence. |
| 10 | [Account Verification Part 2](10-onboarding-account-verification-part2.png) | Provides additional employee account configuration verification evidence. |
| 11 | [Account Verification Part 3](11-onboarding-account-verification-part3.png) | Provides additional employee account configuration verification evidence. |

### Initial Benchmark Results

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Script-reported successful accounts | 9 |
| Script-reported passed attribute checks | 99 of 99 |
| Manual onboarding baseline | 1,148.00 seconds |
| Automated execution duration | 38.62 seconds |
| Initial execution time reduction | 96.64% |
| Script-reported employee accuracy | 100% |

The initial script execution reported successful account creation and configuration verification.

Subsequent independent verification identified a missing employee account. Therefore, the initial script-reported results must be distinguished from the final independently verified results.

Screenshots 09 through 11 provide supporting account configuration evidence and should not be interpreted as proof that all nine accounts passed independent verification before recovery.

## 6. Discrepancy Identification and Recovery

| ID | Screenshot | Description |
|---|---|---|
| 12 | [Post-Restart Account Discrepancy](12-onboarding-post-restart-discrepancy.png) | Documents the missing EMP009 employee account identified during independent verification following a virtual machine restart. |
| 13 | [Recovery Preview](13-onboarding-recovery-preview.png) | Demonstrates duplicate account detection and identification of the single missing employee account using WhatIf. |
| 14 | [Recovery Execution](14-onboarding-recovery-execution.png) | Documents successful creation of the missing account while skipping the eight existing employee accounts. |

### Discrepancy and Recovery Results

| Metric | Result |
|---|---:|
| Expected employee accounts | 9 |
| Initially independently verified accounts | 8 |
| Missing employee accounts | 1 |
| Initial independent employee accuracy | 88.89% |
| Existing accounts skipped during recovery | 8 |
| Accounts successfully recovered | 1 |
| Recovery attribute checks passed | 11 of 11 |
| Recovery execution duration | 15.56 seconds |
| Combined automation execution duration | 54.18 seconds |
| Combined execution time reduction | 95.28% |

The missing account was identified following a virtual machine restart. The underlying cause was not conclusively established.

The combined execution duration excludes troubleshooting, restart time, diagnostic testing, recovery previews, and independent verification.

## 7. Final Independent Verification

| ID | Screenshot | Description |
|---|---|---|
| 15 | [Final Independent Verification](15-onboarding-final-independent-verification.png) | Confirms successful independent verification of all nine employee accounts and all 99 required configuration checks following recovery. |
| 16 | [Reusable Verification Script Execution](16-onboarding-reusable-verification-execution.png) | Demonstrates successful repeatable account configuration validation using the dedicated read-only PowerShell verification script. |

### Final Verification Results

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Employee accounts | 9 | 9 | Passed |
| Verified employee accounts | 9 | 9 | Passed |
| Failed employees | 0 | 0 | Passed |
| Missing employees | 0 | 0 | Passed |
| Verification errors | 0 | 0 | Passed |
| Attribute checks | 99 | 99 | Passed |
| Employee configuration accuracy | 100% | 100% | Passed |
| Attribute configuration accuracy | 100% | 100% | Passed |

## 8. Development Milestone Status

| Development Activity | Status |
|---|---|
| Employee dataset preparation | Complete |
| Initial dataset integrity validation | Passed |
| Onboarding script development | Complete |
| Source script syntax validation | Passed |
| Onboarding script deployment | Complete |
| Onboarding script integrity validation | Passed |
| WhatIf safety testing | Passed |
| Initial automated onboarding execution | Passed |
| Initial independent account verification | Failed |
| Duplicate account prevention | Passed |
| Automated account recovery | Passed |
| Final independent account verification | Passed on Retest |
| Reusable verification script development | Complete |
| Reusable verification script execution | Passed |
| Onboarding invalid input testing | Pending |
| Explicit Confirm parameter testing | Pending |
| Offboarding script development | Pending |
| Automated offboarding benchmark | Pending |

## 9. Related Project Resources

- [Main Project README](../../README.md)
- [Project Requirements](../../docs/project-requirements.md)
- [Implementation Journal](../../docs/implementation-journal.md)
- [Employee Dataset Documentation](../../data/README.md)
- [Employee Onboarding Script](../../scripts/Invoke-EmployeeOnboarding.ps1)
- [Independent Onboarding Verification Script](../../testing/Test-EmployeeOnboarding.ps1)
- [Manual Benchmark Results](../../testing/manual-baseline-results.md)
- [Automated Onboarding Test Results](../../testing/automated-onboarding-results.md)

## 10. Evidence Management

Screenshots are maintained in chronological order within this directory.

The evidence preserves successful test results, identified discrepancies, corrective actions, and subsequent verification outcomes to provide a transparent record of project development.

All employee information used in this project is fictional.

Passwords and authentication credentials must not be included in repository screenshots or supporting documentation.

## 11. Conclusion

The employee onboarding automation development milestone demonstrated successful CSV-driven account provisioning, departmental organizational unit assignment, non-destructive execution previews, duplicate account prevention, automated recovery, and independent configuration verification.

The initial automated execution achieved a 96.64% measured processing time reduction compared with the manual onboarding baseline.

Following identification and recovery of a missing employee account, the combined automation execution time demonstrated a 95.28% measured processing time reduction.

Final independent verification and subsequent reusable verification script execution confirmed 100% employee configuration accuracy across all nine employee accounts and all 99 required configuration checks.

Valid-record onboarding functionality has been successfully demonstrated. Additional error handling and confirmation testing remain pending.

The verified employee accounts will be retained for the automated offboarding benchmark.

**Current Milestone Status: Valid-Record Onboarding Passed Following Recovery.**


# Automation Development Evidence

## 1. Overview

This directory contains supporting screenshot evidence for the employee lifecycle automation development phase of the Active Directory Lifecycle Automation project.

The screenshots document dataset preparation, PowerShell script validation, deployment, safety testing, performance benchmarking, independent verification, discrepancy identification, corrective action, account deactivation, and repeatable configuration testing.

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
| Total Screenshots | 25 |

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

## 4. Onboarding WhatIf Safety Testing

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

## 7. Final Independent Onboarding Verification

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

These verified employee accounts were subsequently used for the standard automated offboarding benchmark.

## 8. Offboarding Script Development and Deployment

| ID | Screenshot | Description |
|---|---|---|
| 17 | [Offboarding Script Syntax Validation](17-offboarding-script-syntax-validation.png) | Documents successful host-side PowerShell syntax validation with zero detected syntax errors. |
| 18 | [Offboarding Deployment Validation](18-offboarding-deployment-validation.png) | Documents deployment integrity validation, PowerShell compatibility, dataset availability, syntax validation, and Active Directory service readiness. |
| 19 | [Offboarding Pre-Deactivation Validation](19-offboarding-pre-deactivation-validation.png) | Confirms that all nine target employee accounts existed and were enabled before automated offboarding. |

### 8.1 Development and Deployment Results

| Metric | Result |
|---|---|
| Offboarding script development | Complete |
| Host PowerShell version | 5.1.26100.9818 |
| Server PowerShell version | 5.1.20348.558 |
| Host syntax errors | 0 |
| Server syntax errors | 0 |
| Source and deployed script hashes | Matching |
| Source and deployed dataset hashes | Matching |
| Employee offboarding requests | 9 |
| Authorized employee OUs | IT, HR, Sales |
| Deployment validation | Passed |

The offboarding script incorporates employee identity matching, authorized organizational unit validation, already-disabled account detection, ShouldProcess support, account deactivation, configuration verification, exception handling, and structured reporting.

### 8.2 Pre-Deactivation Account Validation

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Employee accounts | 9 | 9 | Passed |
| Retrieved accounts | 9 | 9 | Passed |
| Enabled accounts | 9 | 9 | Passed |
| Disabled accounts | 0 | 0 | Passed |

### 8.3 Persistent Configuration Snapshot

Before executing automated offboarding, a persistent XML configuration snapshot was created to support independent configuration preservation verification.

| Metric | Result |
|---|---|
| Snapshot filename | pre-offboarding-configuration.xml |
| Snapshot location | C:\ADLifecycle\logs |
| Snapshot exists | True |
| Saved accounts | 9 |
| Enabled accounts | 9 |
| Snapshot file size | 49,808 bytes |
| Snapshot validation | Passed |

The configuration snapshot is retained locally within the laboratory environment and excluded from the GitHub repository.

Snapshot validation was recorded in the automated offboarding test results rather than through a separate screenshot.

## 9. Offboarding WhatIf Safety Testing

| ID | Screenshot | Description |
|---|---|---|
| 20 | [Offboarding WhatIf Execution](20-offboarding-whatif-execution.png) | Documents successful preview execution for all nine employee requests without attempting account deactivation. |
| 21 | [Offboarding WhatIf Verification](21-offboarding-whatif-verification.png) | Independently confirms that all nine employee accounts remained enabled following preview execution. |

### 9.1 WhatIf Execution Results

| Metric | Result |
|---|---:|
| Employee requests | 9 |
| Previewed accounts | 9 |
| Attempted deactivations | 0 |
| Successful deactivations | 0 |
| Rejected requests | 0 |
| Skipped requests | 0 |
| Failed requests | 0 |
| Verification failures | 0 |
| Preview execution duration | 1.42 seconds |
| Average processing duration | 0.16 seconds |

Employee accuracy, configuration accuracy, and batch completion were correctly reported as not applicable because no account deactivations were attempted.

### 9.2 Independent WhatIf Verification

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Retrieved accounts | 9 | 9 | Passed |
| Enabled accounts | 9 | 9 | Passed |
| Disabled accounts | 0 | 0 | Passed |

The WhatIf safety test demonstrated that standard preview execution did not deactivate any target employee accounts.

Independent preview verification confirmed account status preservation but did not compare every configuration property against the saved snapshot.

Unauthorized OU rejection and explicit confirmation testing remain pending.

## 10. Automated Offboarding Benchmark

| ID | Screenshot | Description |
|---|---|---|
| 22 | [Automated Offboarding Benchmark Execution](22-offboarding-benchmark-execution.png) | Documents successful automated deactivation of all nine employee accounts, internal configuration verification, execution duration, and processing accuracy. |

### 10.1 Benchmark Results

| Metric | Result |
|---|---:|
| Employee requests processed | 9 |
| Successful account deactivations | 9 |
| Attempted account deactivations | 9 |
| Rejected requests | 0 |
| Skipped requests | 0 |
| Failed requests | 0 |
| Verification failures | 0 |
| Passed configuration checks | 135 of 135 |
| Employee accuracy | 100% |
| Configuration accuracy | 100% |
| Batch completion | 100% |
| Automated execution duration | 1.33 seconds |
| Average processing duration | 0.15 seconds |

### 10.2 Performance Comparison

| Metric | Manual | Automated |
|---|---:|---:|
| Employee requests | 9 | 9 |
| Successfully disabled accounts | 9 | 9 |
| Employee accuracy | 100% | 100% |
| Processing duration | 258.00 seconds | 1.33 seconds |
| Average processing duration | 28.67 seconds | 0.15 seconds |

| Performance Measurement | Result |
|---|---:|
| Required processing time reduction | 50% |
| Maximum acceptable automated duration | 129 seconds |
| Actual automated execution duration | 1.33 seconds |
| Measured processing time reduction | 99.48% |
| Measured processing time saved | 256.67 seconds |
| Manual-to-automated execution time ratio | 193.98 |
| Performance acceptance | Passed |

All nine employee accounts were successfully disabled during the initial automated offboarding benchmark.

No corrective benchmark execution was required.

## 11. Independent Offboarding Verification

| ID | Screenshot | Description |
|---|---|---|
| 23 | [Independent Account Verification](23-offboarding-independent-account-verification.png) | Confirms that all nine employee accounts remained present in Active Directory and were disabled following automated offboarding. |
| 24 | [Independent Configuration Verification](24-offboarding-independent-configuration-verification.png) | Documents successful independent comparison of all nine employee account configurations against the persistent pre-offboarding XML snapshot. |
| 25 | [Reusable Verification Script Execution](25-offboarding-reusable-verification-execution.png) | Demonstrates successful repeatable configuration verification using the dedicated read-only offboarding verification script. |

### 11.1 Independent Account Deactivation Results

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Employee accounts | 9 | 9 | Passed |
| Retrieved accounts | 9 | 9 | Passed |
| Enabled accounts | 0 | 0 | Passed |
| Disabled accounts | 9 | 9 | Passed |
| Employee deactivation accuracy | 100% | 100% | Passed |

### 11.2 Configuration Preservation Checks

Fifteen independent checks were performed for each employee account.

| Check | Expected Result |
|---|---|
| Object GUID | Unchanged |
| Employee ID | Unchanged |
| SAM account name | Unchanged |
| Enabled status | False |
| Distinguished name | Unchanged |
| Given name | Unchanged |
| Surname | Unchanged |
| Display name | Unchanged |
| User principal name | Unchanged |
| Department | Unchanged |
| Job title | Unchanged |
| Direct group membership | Unchanged |
| Password last-set attribute | Unchanged |
| Account name | Unchanged |
| Security identifier | Unchanged |

### 11.3 Independent Configuration Verification Results

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Employee accounts | 9 | 9 | Passed |
| Verified accounts | 9 | 9 | Passed |
| Passed accounts | 9 | 9 | Passed |
| Configuration checks | 135 | 135 | Passed |
| Employee accuracy | 100% | 100% | Passed |
| Configuration accuracy | 100% | 100% | Passed |

All fourteen selected configuration properties were preserved for each employee account while the enabled status was intentionally changed to False.

### 11.4 Reusable Verification Script Results

The dedicated offboarding verification script independently reproduced the successful configuration verification results.

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Expected accounts | 9 | 9 | Passed |
| Verified accounts | 9 | 9 | Passed |
| Existing accounts | 9 | 9 | Passed |
| Missing accounts | 0 | 0 | Passed |
| Unknown accounts | 0 | 0 | Passed |
| Enabled accounts | 0 | 0 | Passed |
| Disabled accounts | 9 | 9 | Passed |
| Passed accounts | 9 | 9 | Passed |
| Failed accounts | 0 | 0 | Passed |
| Configuration checks | 135 | 135 | Passed |
| Employee accuracy | 100% | 100% | Passed |
| Configuration accuracy | 100% | 100% | Passed |
| Overall status | Passed | Passed | Passed |

The reusable verification script passed host-side syntax validation, was successfully deployed to DC01, and had matching normalized source and deployed hashes.

The exact reusable verification script hash and separate server-side parser output were not retained in the recorded test results.

## 12. Consolidated Employee Lifecycle Performance

### 12.1 Processing Time Comparison

| Operation | Manual Duration | Automated Duration | Time Reduction |
|---|---:|---:|---:|
| Employee onboarding | 1,148.00 seconds | 54.18 seconds | 95.28% |
| Employee offboarding | 258.00 seconds | 1.33 seconds | 99.48% |
| Combined lifecycle operations | 1,406.00 seconds | 55.51 seconds | 96.05% |

The automated onboarding duration includes the initial execution and subsequent recovery execution.

### 12.2 Accuracy Comparison

| Operation | Manual Accuracy | Final Automated Accuracy |
|---|---:|---:|
| Employee onboarding | 88.89% | 100% |
| Employee offboarding | 100% | 100% |

The original manual onboarding accuracy reflects the username discrepancy identified before the subsequent dataset correction.

The final automated onboarding accuracy reflects successful recovery and independent verification following the missing account discrepancy.

### 12.3 Consolidated Performance Results

| Metric | Result |
|---|---:|
| Total manual processing duration | 1,406.00 seconds |
| Total automated execution duration | 55.51 seconds |
| Total measured processing time saved | 1,350.49 seconds |
| Combined measured time reduction | 96.05% |
| Required time reduction | 50% |
| Final standard onboarding accuracy | 100% |
| Final standard offboarding accuracy | 100% |

The standard employee lifecycle benchmarks exceeded the measured processing time reduction target.

The manual and automated measurements do not represent identical end-to-end operational timing boundaries. Automated execution durations exclude separate independent verification, deployment, documentation, and onboarding recovery troubleshooting.

## 13. Development Milestone Status

| Development Activity | Status |
|---|---|
| Employee dataset preparation | Complete |
| Initial dataset integrity validation | Passed |
| Onboarding script development | Complete |
| Onboarding source script syntax validation | Passed |
| Onboarding script deployment | Complete |
| Onboarding script integrity validation | Passed |
| Onboarding WhatIf safety testing | Passed |
| Initial automated onboarding execution | Passed |
| Initial independent onboarding verification | Failed |
| Duplicate account prevention | Passed |
| Automated account recovery | Passed |
| Final independent onboarding verification | Passed on Retest |
| Reusable onboarding verification script development | Complete |
| Reusable onboarding verification script execution | Passed |
| Offboarding script development | Complete |
| Offboarding source script syntax validation | Passed |
| Offboarding script deployment | Complete |
| Offboarding script integrity validation | Passed |
| Pre-deactivation account validation | Passed |
| Persistent configuration snapshot creation | Passed |
| Offboarding WhatIf safety testing | Passed |
| Independent offboarding WhatIf verification | Passed |
| Automated offboarding benchmark | Passed |
| Independent account deactivation verification | Passed |
| Independent configuration preservation verification | Passed |
| Reusable offboarding verification script development | Complete |
| Reusable offboarding verification script execution | Passed |
| Standard measured performance targets | Passed |
| Standard final employee accuracy targets | Passed |
| Onboarding invalid input testing | Pending |
| Offboarding mixed request testing | Pending |
| Unauthorized OU rejection testing | Pending |
| Explicit Confirm parameter testing | Pending |
| Final project acceptance | Pending |

## 14. Evidence Inventory Summary

### 14.1 Automation Development Evidence

| Evidence Category | Screenshot Range | Count |
|---|---|---:|
| Employee dataset preparation | 01-02 | 2 |
| Onboarding script development and deployment | 03-04 | 2 |
| Onboarding WhatIf safety testing | 05-07 | 3 |
| Automated onboarding benchmark | 08-11 | 4 |
| Discrepancy identification and recovery | 12-14 | 3 |
| Final independent onboarding verification | 15-16 | 2 |
| Offboarding script development and deployment | 17-19 | 3 |
| Offboarding WhatIf safety testing | 20-21 | 2 |
| Automated offboarding benchmark | 22 | 1 |
| Independent offboarding verification | 23-25 | 3 |
| **Total** | **01-25** | **25** |

### 14.2 Project Evidence Inventory

| Evidence Directory | Screenshot Count |
|---|---:|
| 01-infrastructure-setup | 31 |
| 02-desktop-infrastructure | 17 |
| 03-automation-development | 25 |
| 04-manual-baseline | 10 |
| **Total Project Screenshots** | **83** |

The current inventory validation confirmed all 25 automation development screenshot filenames and nonzero file sizes, together with a total project screenshot count of 83.

Individual counts for the other evidence directories are carried forward from the previous evidence inventory.

## 15. Related Project Resources

- [Main Project README](../../README.md)
- [Project Requirements](../../docs/project-requirements.md)
- [Implementation Journal](../../docs/implementation-journal.md)
- [Employee Dataset Documentation](../../data/README.md)
- [Employee Onboarding Script](../../scripts/Invoke-EmployeeOnboarding.ps1)
- [Employee Offboarding Script](../../scripts/Invoke-EmployeeOffboarding.ps1)
- [Independent Onboarding Verification Script](../../testing/Test-EmployeeOnboarding.ps1)
- [Independent Offboarding Verification Script](../../testing/Test-EmployeeOffboarding.ps1)
- [Manual Benchmark Results](../../testing/manual-baseline-results.md)
- [Automated Onboarding Test Results](../../testing/automated-onboarding-results.md)
- [Automated Offboarding Test Results](../../testing/automated-offboarding-results.md)

## 16. Evidence Management

Screenshots are maintained in numbered development sequence within this directory.

The evidence preserves successful test results, identified discrepancies, corrective actions, and subsequent verification outcomes to provide a transparent record of project development.

All employee information used in this project is fictional.

Passwords and authentication credentials must not be included in repository screenshots or supporting documentation.

Raw configuration snapshots, local execution logs, and other potentially sensitive environment-specific records are retained locally and excluded from the repository.

Initial benchmark results and subsequent recovery results are documented separately to maintain the integrity of the original test evidence.

Screenshot inventory validation establishes file presence, naming, and nonzero file sizes. It does not independently establish the visual contents of every screenshot.

## 17. Testing Limitations

The following limitations apply to the automation development evidence:

- Testing was performed within an isolated Active Directory laboratory.
- Standard onboarding and offboarding benchmarks each contained nine fictional employee accounts.
- The results do not establish performance at enterprise scale.
- The initial onboarding execution and subsequent recovery execution are documented separately.
- The underlying cause of the missing onboarding account was not conclusively established.
- Automated execution durations exclude separate independent verification and recovery troubleshooting.
- Account deactivation does not establish immediate termination of existing authenticated sessions.
- Configuration preservation testing covers selected properties rather than every Active Directory attribute.
- Direct group membership verification does not establish preservation of primary, nested, or effective group memberships.
- Password last-set verification does not independently verify password contents.
- Authorized organizational unit restrictions are application-level safeguards rather than replacements for Active Directory permissions.
- Concurrent account modifications and multi-domain environments were not evaluated.
- Mixed valid and invalid request testing remains pending.
- Unauthorized organizational unit rejection testing remains pending.
- Explicit confirmation and declined operation testing remain pending.

## 18. Conclusion

The employee onboarding automation development milestone demonstrated successful CSV-driven account provisioning, departmental organizational unit assignment, non-destructive execution previews, duplicate account prevention, automated recovery, and independent configuration verification.

The initial automated onboarding execution achieved a 96.64% measured processing time reduction compared with the manual onboarding baseline.

Following identification and recovery of a missing employee account, the combined onboarding automation execution time demonstrated a 95.28% measured processing time reduction.

Final independent onboarding verification and subsequent reusable verification script execution confirmed 100% employee configuration accuracy across all nine employee accounts and all 99 required configuration checks.

The employee offboarding automation development milestone demonstrated successful CSV-driven account deactivation, employee identity validation, non-destructive execution previews, configuration preservation, and independent verification.

The initial automated offboarding benchmark successfully disabled all nine employee accounts in 1.33 seconds, representing a measured processing time reduction of 99.48% compared with the manual offboarding baseline.

Independent configuration verification and subsequent reusable verification script execution confirmed 100% employee accuracy and 100% configuration accuracy across all nine disabled employee accounts and all 135 required configuration checks.

The combined standard employee lifecycle benchmarks demonstrated a measured processing time reduction of 96.05%.

Standard valid-record onboarding and offboarding functionality has been successfully demonstrated. Additional error handling, organizational unit restriction, and confirmation testing remain pending.

The nine standard automated benchmark employee accounts remain disabled following successful offboarding verification.

**Current Milestone Status: Standard Onboarding Passed Following Recovery; Standard Offboarding Passed; Additional Safety and Error Handling Testing Pending.**


# Automated Employee Offboarding Test Results

## 1. Document Information

| Field | Value |
|---|---|
| Project | Automated Employee Onboarding and Offboarding Using PowerShell and Active Directory |
| Author | Kyle Sowers |
| Test Date | November 29, 2026 |
| Document Version | 1.0.0 |
| SDLC Phase | Development |
| Test Category | Functional, Performance, and Configuration Verification |
| Environment | Isolated Active Directory Laboratory |
| Standard Offboarding Test Status | Passed |

---

## 2. Purpose

This document records the development, deployment, functional testing,
performance benchmarking, and independent verification of the automated
employee offboarding solution.

The primary objectives were to:

- Automate employee account deactivation using PowerShell.
- Validate employee identities before modifying accounts.
- Restrict processing to authorized employee organizational units.
- Prevent unintended account modifications during preview execution.
- Preserve existing employee account configuration.
- Reduce processing time compared with the manual offboarding baseline.
- Achieve 100% offboarding accuracy for valid employee requests.
- Provide repeatable and independently verifiable test results.

All employee records used during testing were fictional.

---

## 3. Test Environment

| Component | Configuration |
|---|---|
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Active Directory Domain | corp.example.test |
| NetBIOS Domain | CORP |
| Domain Controller IPv4 Address | 192.168.50.10 |
| Virtual Network | CorpLab |
| Network Type | VirtualBox Internal Network |
| Domain Controller Memory | 6 GB |
| Virtual Processors | 4 |
| Virtual Disk Capacity | 100 GB |
| Host PowerShell Version | 5.1.26100.9818 |
| Server PowerShell Version | 5.1.20348.558 |
| Required PowerShell Module | ActiveDirectory |
| Authorized Employee OUs | IT, HR, Sales |
| Server Deployment Directory | C:\ADLifecycle |

The solution was developed and tested within an isolated laboratory
environment. No production Active Directory systems or actual employee
accounts were used.

---

## 4. Test Components

### 4.1 Automation Script

Repository location:

` scripts/Invoke-EmployeeOffboarding.ps1 `

Server deployment location:

` C:\ADLifecycle\scripts\Invoke-EmployeeOffboarding.ps1 `

The script implements the following functionality:

- Active Directory environment validation.
- CSV file and required column validation.
- Employee record validation.
- Employee ID and username matching.
- Authorized organizational unit validation.
- Existing account lookup.
- Already-disabled account detection.
- PowerShell ShouldProcess support.
- WhatIf and Confirm parameter support.
- Employee account deactivation.
- Post-deactivation configuration verification.
- Per-employee exception handling.
- Execution time measurement.
- Structured employee processing results.
- Employee and configuration accuracy calculations.
- Batch completion reporting.

The script uses Disable-ADAccount to deactivate employee accounts
without intentionally deleting, relocating, or otherwise modifying
unrelated account configuration.

### 4.2 Standard Offboarding Dataset

Repository location:

` data/employees-offboarding.csv `

The standard dataset contains nine fictional employee offboarding
requests distributed equally across three departments.

| Employee ID | Username | Department |
|---|---|---|
| EMP001 | jmitchell | IT |
| EMP002 | sbennett | IT |
| EMP003 | mreed | IT |
| EMP004 | ecarter | HR |
| EMP005 | dbrooks | HR |
| EMP006 | jmorgan | HR |
| EMP007 | dturner | Sales |
| EMP008 | acollins | Sales |
| EMP009 | rhayes | Sales |

Department information was obtained from the corresponding onboarding
records and existing Active Directory accounts. Department is not a
required column in the offboarding CSV.

### 4.3 Independent Verification Script

Repository location:

` testing/Test-EmployeeOffboarding.ps1 `

Server deployment location:

` C:\ADLifecycle\testing\Test-EmployeeOffboarding.ps1 `

The independent verification script performs read-only Active Directory
queries and compares current employee account configurations against
a previously captured configuration snapshot.

The verification script operates independently of the automation
script's internal verification results.

---

## 5. Acceptance Criteria

| ID | Acceptance Criterion | Required Result |
|---|---|---|
| OFF-AC01 | Host-side script syntax validation | Zero syntax errors |
| OFF-AC02 | Deployment integrity validation | Matching normalized SHA-256 hashes |
| OFF-AC03 | Pre-deactivation account validation | Nine existing and enabled accounts |
| OFF-AC04 | WhatIf execution | Nine previewed requests and zero attempted deactivations |
| OFF-AC05 | Independent WhatIf verification | All nine accounts remain enabled |
| OFF-AC06 | Standard automated offboarding | Nine successful account deactivations |
| OFF-AC07 | Employee offboarding accuracy | 100% |
| OFF-AC08 | Configuration verification accuracy | 100% |
| OFF-AC09 | Processing time reduction | At least 50% |
| OFF-AC10 | Independent configuration verification | All 135 checks passed |
| OFF-AC11 | Reusable verification execution | Overall status of Passed |
| OFF-AC12 | Mixed valid and invalid request handling | Expected outcomes for all test records |
| OFF-AC13 | Unauthorized OU rejection | No unauthorized account modification |
| OFF-AC14 | Explicit confirmation handling | Declined operations do not modify accounts |

OFF-AC12 through OFF-AC14 are reserved for subsequent testing.

---

## 6. Manual Offboarding Performance Baseline

The manual offboarding benchmark was completed using Active Directory
Users and Computers before the automated offboarding benchmark.

The manual benchmark used a separate cohort of nine fictional employee
accounts with an equivalent departmental distribution.

| Measurement | Baseline Result |
|---|---:|
| Employee requests | 9 |
| Successfully disabled accounts | 9 |
| Employee accuracy | 100% |
| Total processing time | 258 seconds |
| Total processing time | 4 minutes, 18 seconds |
| Average processing time per employee | 28.67 seconds |

The project requires a minimum processing time reduction of 50%.

Maximum acceptable automated processing time:

258 seconds x 0.50 = 129 seconds

The automated offboarding solution must therefore complete the standard
nine-employee benchmark within 129 seconds to satisfy the measured
execution time target.

Additional manual benchmark information is available in:

[Manual Baseline Results](manual-baseline-results.md)

---

## 7. Script Development and Syntax Validation

### 7.1 Development Environment

The employee offboarding script was developed using Visual Studio Code
and Windows PowerShell 5.1 on the physical desktop host.

The script was reviewed before deployment to improve employee identity
validation, organizational unit restrictions, and ShouldProcess
behavior.

### 7.2 Code Review Improvements

The following improvements were incorporated before deployment:

- Defined the authorized IT, HR, and Sales organizational units.
- Applied case-sensitive employee ID format validation.
- Added direct organizational unit membership validation.
- Applied case-sensitive employee ID and username comparisons.
- Revalidated account identity and authorized OU membership before
  account deactivation.
- Explicitly propagated WhatIf behavior to Disable-ADAccount.

These safeguards are application-level controls and do not replace
Active Directory permissions or delegated administrative access controls.

### 7.3 Host-Side Syntax Validation

| Measurement | Result |
|---|---|
| Script | Invoke-EmployeeOffboarding.ps1 |
| PowerShell version | 5.1.26100.9818 |
| Syntax errors | 0 |
| Validation status | Passed |

Syntax validation confirmed that the script could be parsed successfully
before deployment.

Evidence:

[17 - Offboarding Script Syntax Validation](../screenshots/03-automation-development/17-offboarding-script-syntax-validation.png)

---

## 8. Deployment and Integrity Validation

The offboarding script and standard CSV dataset were transferred to
the domain controller.

### 8.1 Deployment Locations

| Component | Deployment Location |
|---|---|
| Offboarding script | C:\ADLifecycle\scripts\Invoke-EmployeeOffboarding.ps1 |
| Offboarding dataset | C:\ADLifecycle\data\employees-offboarding.csv |
| Verification directory | C:\ADLifecycle\testing |
| Local snapshot directory | C:\ADLifecycle\logs |

### 8.2 Normalized SHA-256 Integrity Validation

Source and deployed file contents were normalized before calculating
SHA-256 hashes.

Normalization included:

- Converting CRLF line endings to LF.
- Removing trailing whitespace at the end of the document.
- Encoding normalized content as UTF-8.

| Component | Normalized SHA-256 |
|---|---|
| Offboarding script | A8AA33F1C6627B4EE5DB1F9C2930029AE5EE593CC7B7834C3F9048D0278075EA |
| Offboarding CSV | AE3F46F52522D997EF7BFD62DFB768CB25FCB95F7D84646DBF80BE366DE8F77D |

The source and deployed hashes matched for both components.

These hashes represent normalized content integrity at the time of
deployment validation rather than byte-for-byte file equality.

### 8.3 Deployment Validation Results

| Validation | Result |
|---|---|
| Script deployed | Passed |
| Dataset deployed | Passed |
| Script integrity | Passed |
| Dataset integrity | Passed |
| Server-side syntax errors | 0 |
| Imported employee requests | 9 |
| Active Directory services | Running |
| Deployment status | Passed |

Evidence:

[18 - Offboarding Deployment Validation](../screenshots/03-automation-development/18-offboarding-deployment-validation.png)

---

## 9. Pre-Deactivation Account Validation

Before automated offboarding, all nine target accounts were independently
retrieved from Active Directory.

| Measurement | Result |
|---|---:|
| Expected accounts | 9 |
| Retrieved accounts | 9 |
| Enabled accounts | 9 |
| Disabled accounts | 0 |

Employee IDs, usernames, departmental attributes, and enabled account
status were confirmed before benchmark execution.

Evidence:

[19 - Offboarding Pre-Deactivation Validation](../screenshots/03-automation-development/19-offboarding-pre-deactivation-validation.png)

### 9.1 Persistent Configuration Snapshot

A persistent XML configuration snapshot was created before offboarding
to support independent post-deactivation verification.

Snapshot location:

` C:\ADLifecycle\logs\pre-offboarding-configuration.xml `

| Measurement | Result |
|---|---|
| Snapshot exists | True |
| Saved accounts | 9 |
| Enabled accounts | 9 |
| File size | 49,808 bytes |
| Snapshot validation | Passed |

The snapshot contains selected account identity and configuration
properties required for independent verification.

The raw configuration snapshot is retained locally and is excluded
from the GitHub repository.

---

## 10. WhatIf Functional Testing

### 10.1 Test Execution

The offboarding script was executed using the WhatIf and Verbose
parameters before actual account deactivation.

```powershell
$OffboardingPreview = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv" `
    -WhatIf `
    -Verbose
```

### 10.2 Execution Results

| Measurement | Actual Result |
|---|---:|
| Total requests | 9 |
| Successful accounts | 0 |
| Rejected accounts | 0 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 9 |
| Declined accounts | 0 |
| Attempted accounts | 0 |
| Total attribute checks | 0 |
| Passed attribute checks | 0 |
| Employee accuracy | N/A |
| Attribute accuracy | N/A |
| Batch completion | N/A |
| Elapsed time | 1.42 seconds |
| Average processing time | 0.16 seconds |

All nine employee requests returned a Preview status.

The script correctly reported accuracy and batch completion as not
applicable because no account deactivations were attempted.

Evidence:

[20 - Offboarding WhatIf Execution](../screenshots/03-automation-development/20-offboarding-whatif-execution.png)

### 10.3 Independent WhatIf Verification

Following preview execution, Active Directory was independently queried
to verify that all nine accounts remained enabled.

| Measurement | Result |
|---|---:|
| Expected accounts | 9 |
| Retrieved accounts | 9 |
| Enabled accounts | 9 |
| Disabled accounts | 0 |

The WhatIf test confirmed that the standard preview execution did not
deactivate any target employee accounts.

This verification established account status preservation but did not
independently compare every configuration property during preview.

Evidence:

[21 - Offboarding WhatIf Verification](../screenshots/03-automation-development/21-offboarding-whatif-verification.png)

WhatIf test status: Passed.

---

## 11. Automated Offboarding Benchmark

### 11.1 Benchmark Execution

The standard employee offboarding script was executed without WhatIf,
Verbose, or explicit Confirm parameters.

```powershell
$OffboardingResults = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv"
```

The script measured execution time using its internal stopwatch.

### 11.2 Employee Processing Results

| Employee ID | Username | Status | Passed Checks | Total Checks |
|---|---|---|---:|---:|
| EMP001 | jmitchell | Success | 15 | 15 |
| EMP002 | sbennett | Success | 15 | 15 |
| EMP003 | mreed | Success | 15 | 15 |
| EMP004 | ecarter | Success | 15 | 15 |
| EMP005 | dbrooks | Success | 15 | 15 |
| EMP006 | jmorgan | Success | 15 | 15 |
| EMP007 | dturner | Success | 15 | 15 |
| EMP008 | acollins | Success | 15 | 15 |
| EMP009 | rhayes | Success | 15 | 15 |
| **Total** | | | **135** | **135** |

### 11.3 Execution Summary

| Measurement | Actual Result |
|---|---:|
| Total requests | 9 |
| Successful accounts | 9 |
| Rejected accounts | 0 |
| Skipped accounts | 0 |
| Failed accounts | 0 |
| Verification failures | 0 |
| Previewed accounts | 0 |
| Declined accounts | 0 |
| Attempted accounts | 9 |
| Total attribute checks | 135 |
| Passed attribute checks | 135 |
| Employee accuracy | 100% |
| Attribute accuracy | 100% |
| Batch completion | 100% |
| Elapsed time | 1.33 seconds |
| Average processing time | 0.15 seconds |

All nine employee accounts were successfully disabled during the
initial automated benchmark.

All internal configuration verification checks passed.

No corrective benchmark execution was required.

Evidence:

[22 - Offboarding Benchmark Execution](../screenshots/03-automation-development/22-offboarding-benchmark-execution.png)

---

## 12. Independent Post-Offboarding Verification

### 12.1 Account Deactivation Verification

Following the automated benchmark, Active Directory was independently
queried to verify that all nine employee accounts remained present
and were disabled.

| Employee ID | Username | Department | Enabled |
|---|---|---|---|
| EMP001 | jmitchell | IT | False |
| EMP002 | sbennett | IT | False |
| EMP003 | mreed | IT | False |
| EMP004 | ecarter | HR | False |
| EMP005 | dbrooks | HR | False |
| EMP006 | jmorgan | HR | False |
| EMP007 | dturner | Sales | False |
| EMP008 | acollins | Sales | False |
| EMP009 | rhayes | Sales | False |

| Measurement | Result |
|---|---:|
| Expected accounts | 9 |
| Retrieved accounts | 9 |
| Enabled accounts | 0 |
| Disabled accounts | 9 |
| Independent deactivation accuracy | 100% |

Evidence:

[23 - Offboarding Independent Account Verification](../screenshots/03-automation-development/23-offboarding-independent-account-verification.png)

### 12.2 Configuration Preservation Verification

The current account configurations were independently compared against
the persistent pre-offboarding XML snapshot.

Fifteen checks were performed for each employee account.

| Check ID | Configuration Check | Expected Result |
|---|---|---|
| OFF-V01 | Object GUID | Unchanged |
| OFF-V02 | Employee ID | Unchanged |
| OFF-V03 | SAM account name | Unchanged |
| OFF-V04 | Enabled status | False |
| OFF-V05 | Distinguished name | Unchanged |
| OFF-V06 | Given name | Unchanged |
| OFF-V07 | Surname | Unchanged |
| OFF-V08 | Display name | Unchanged |
| OFF-V09 | User principal name | Unchanged |
| OFF-V10 | Department | Unchanged |
| OFF-V11 | Job title | Unchanged |
| OFF-V12 | Direct group membership | Unchanged |
| OFF-V13 | Password last-set attribute | Unchanged |
| OFF-V14 | Account name | Unchanged |
| OFF-V15 | Security identifier | Unchanged |

### 12.3 Independent Configuration Results

| Employee ID | Username | Passed Checks | Total Checks | Status |
|---|---|---:|---:|---|
| EMP001 | jmitchell | 15 | 15 | Passed |
| EMP002 | sbennett | 15 | 15 | Passed |
| EMP003 | mreed | 15 | 15 | Passed |
| EMP004 | ecarter | 15 | 15 | Passed |
| EMP005 | dbrooks | 15 | 15 | Passed |
| EMP006 | jmorgan | 15 | 15 | Passed |
| EMP007 | dturner | 15 | 15 | Passed |
| EMP008 | acollins | 15 | 15 | Passed |
| EMP009 | rhayes | 15 | 15 | Passed |
| **Total** | | **135** | **135** | **Passed** |

| Measurement | Result |
|---|---:|
| Expected accounts | 9 |
| Verified accounts | 9 |
| Passed accounts | 9 |
| Total configuration checks | 135 |
| Passed configuration checks | 135 |
| Employee accuracy | 100% |
| Configuration accuracy | 100% |

The independent verification confirmed that all nine employee accounts
were disabled while preserving all fourteen selected configuration
properties.

Evidence:

[24 - Offboarding Independent Configuration Verification](../screenshots/03-automation-development/24-offboarding-independent-configuration-verification.png)

---

## 13. Reusable Independent Verification

### 13.1 Verification Script Development

A reusable PowerShell verification script was developed to replace
manually entered configuration comparison commands.

The verification script provides:

- Active Directory environment validation.
- Required CSV column validation.
- Employee identity format validation.
- Duplicate employee identity detection.
- Configuration snapshot validation.
- CSV-to-snapshot identity matching.
- Persistent object GUID lookup.
- Fifteen independent configuration checks per employee.
- Missing account detection.
- Per-employee exception handling.
- Employee and configuration accuracy calculations.
- Structured verification results.
- Overall pass or fail reporting.

The script performs read-only operations.

### 13.2 Syntax and Deployment Validation

| Measurement | Result |
|---|---|
| Script | Test-EmployeeOffboarding.ps1 |
| Host PowerShell version | 5.1.26100.9818 |
| Host syntax errors | 0 |
| Server deployment | Completed |
| Normalized source and deployed hashes | Matching |
| Functional execution | Passed |

The normalized source and deployed hashes were confirmed to match.
The exact hash value and separate server-side parser output were not
retained in the recorded test results.

### 13.3 Verification Execution

```powershell
$IndependentOffboardingVerification = `
    .\testing\Test-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv" `
    -SnapshotPath ".\logs\pre-offboarding-configuration.xml"
```

### 13.4 Verification Summary

| Measurement | Actual Result |
|---|---:|
| Expected accounts | 9 |
| Verified accounts | 9 |
| Existing accounts | 9 |
| Missing accounts | 0 |
| Unknown accounts | 0 |
| Enabled accounts | 0 |
| Disabled accounts | 9 |
| Passed accounts | 9 |
| Failed accounts | 0 |
| Total configuration checks | 135 |
| Passed configuration checks | 135 |
| Employee accuracy | 100% |
| Configuration accuracy | 100% |
| Overall status | Passed |

All nine accounts successfully passed reusable independent
verification.

Evidence:

[25 - Offboarding Reusable Verification Execution](../screenshots/03-automation-development/25-offboarding-reusable-verification-execution.png)

---

## 14. Performance Analysis

### 14.1 Manual and Automated Comparison

| Performance Metric | Manual | Automated |
|---|---:|---:|
| Employee requests | 9 | 9 |
| Successfully disabled accounts | 9 | 9 |
| Employee accuracy | 100% | 100% |
| Total processing time | 258.00 seconds | 1.33 seconds |
| Average processing time | 28.67 seconds | 0.15 seconds |

### 14.2 Processing Time Reduction

Formula:

```text
Time Reduction (%) =
((Manual Time - Automated Time) / Manual Time) x 100
```

Calculation:

```text
((258.00 - 1.33) / 258.00) x 100 = 99.48%
```

### 14.3 Processing Time Saved

```text
258.00 - 1.33 = 256.67 seconds
```

Total measured processing time saved:

4 minutes, 16.67 seconds.

### 14.4 Execution Speed Ratio

```text
258.00 / 1.33 = 193.98
```

The measured manual processing duration was approximately 193.98 times
the automated script execution duration.

### 14.5 Performance Acceptance Evaluation

| Measurement | Required | Actual | Status |
|---|---:|---:|---|
| Processing time reduction | At least 50% | 99.48% | Passed |
| Maximum automated execution time | 129 seconds | 1.33 seconds | Passed |
| Employee accuracy | 100% | 100% | Passed |
| Configuration accuracy | 100% | 100% | Passed |
| Batch completion | 100% | 100% | Passed |

The automated offboarding solution exceeded the measured execution time
reduction target by 49.48 percentage points.

---

## 15. Consolidated Employee Lifecycle Performance

The following results summarize the standard employee onboarding and
offboarding benchmarks completed during development.

| Operation | Manual Time | Automated Time | Time Reduction |
|---|---:|---:|---:|
| Employee onboarding | 1,148.00 seconds | 54.18 seconds | 95.28% |
| Employee offboarding | 258.00 seconds | 1.33 seconds | 99.48% |
| Combined lifecycle operations | 1,406.00 seconds | 55.51 seconds | 96.05% |

The automated onboarding duration includes both the initial 38.62-second
execution and the subsequent 15.56-second recovery execution.

### 15.1 Combined Processing Time Reduction

```text
((1406.00 - 55.51) / 1406.00) x 100 = 96.05%
```

### 15.2 Combined Processing Time Saved

```text
1406.00 - 55.51 = 1350.49 seconds
```

Total measured processing time saved:

22 minutes, 30.49 seconds.

### 15.3 Employee Accuracy Comparison

| Operation | Manual Accuracy | Final Automated Accuracy |
|---|---:|---:|
| Employee onboarding | 88.89% | 100% |
| Employee offboarding | 100% | 100% |

The original manual onboarding accuracy reflects a recorded username
discrepancy before the subsequent dataset correction.

The final automated onboarding accuracy reflects successful recovery
and independent verification following an initial post-restart account
discrepancy.

Initial and recovery onboarding results are documented separately in:

[Automated Onboarding Results](automated-onboarding-results.md)

The consolidated measurements represent measured processing and script
execution durations rather than complete end-to-end operational times.

---

## 16. Acceptance Criteria Evaluation

| ID | Acceptance Criterion | Actual Result | Status |
|---|---|---|---|
| OFF-AC01 | Host-side syntax validation | Zero syntax errors | Passed |
| OFF-AC02 | Deployment integrity | Matching normalized hashes | Passed |
| OFF-AC03 | Pre-deactivation validation | Nine enabled accounts | Passed |
| OFF-AC04 | WhatIf execution | Nine previews, zero attempts | Passed |
| OFF-AC05 | Independent WhatIf verification | Nine enabled accounts | Passed |
| OFF-AC06 | Standard automated offboarding | Nine successful deactivations | Passed |
| OFF-AC07 | Employee accuracy | 100% | Passed |
| OFF-AC08 | Configuration accuracy | 100% | Passed |
| OFF-AC09 | Processing time reduction | 99.48% | Passed |
| OFF-AC10 | Independent configuration verification | 135 of 135 checks passed | Passed |
| OFF-AC11 | Reusable verification execution | Overall status Passed | Passed |
| OFF-AC12 | Mixed request handling | Not yet executed | Pending |
| OFF-AC13 | Unauthorized OU rejection | Not yet executed | Pending |
| OFF-AC14 | Explicit confirmation handling | Not yet executed | Pending |

### 16.1 Acceptance Criteria Summary

| Measurement | Count |
|---|---:|
| Total acceptance criteria | 14 |
| Passed | 11 |
| Failed | 0 |
| Pending | 3 |

Standard employee offboarding functional and performance testing passed.

Overall offboarding acceptance remains incomplete until the remaining
negative and confirmation tests have been executed.

---

## 17. Test Limitations

The following limitations apply to the recorded test results:

- Testing was performed within an isolated Active Directory laboratory.
- All employee records were fictional.
- The standard benchmark contained nine employee accounts.
- Only one standard live offboarding benchmark was performed.
- Results do not establish performance at enterprise scale.
- The automated execution time excludes separate independent verification,
  documentation, deployment, and screenshot collection.
- The manual benchmark includes its final account verification activities.
- The automated benchmark includes internal verification but excludes
  separate independent verification activities.
- Onboarding recovery troubleshooting and interruption time are excluded
  from the consolidated automated execution duration.
- Account deactivation does not establish immediate termination of
  existing authenticated sessions.
- Direct group membership verification does not establish preservation
  of primary, nested, or effective group memberships.
- Password last-set verification does not independently verify password
  contents.
- Configuration preservation testing covers selected properties rather
  than every Active Directory attribute.
- Organizational unit restrictions are application-level safeguards,
  not replacements for Active Directory access control.
- Concurrent account modifications and multi-domain environments were
  not evaluated.
- The exact normalized hash of the reusable verification script was
  not retained in the recorded test results.
- Mixed valid and invalid request handling remains pending.
- Unauthorized organizational unit rejection testing remains pending.
- Explicit confirmation and declined operation testing remain pending.

These limitations must be considered when interpreting the performance
and accuracy results.

---

## 18. Evidence Inventory

| Evidence ID | Description | File |
|---|---|---|
| OFF-E01 | Host-side syntax validation | [Screenshot 17](../screenshots/03-automation-development/17-offboarding-script-syntax-validation.png) |
| OFF-E02 | Deployment integrity and syntax validation | [Screenshot 18](../screenshots/03-automation-development/18-offboarding-deployment-validation.png) |
| OFF-E03 | Pre-deactivation account validation | [Screenshot 19](../screenshots/03-automation-development/19-offboarding-pre-deactivation-validation.png) |
| OFF-E04 | WhatIf execution | [Screenshot 20](../screenshots/03-automation-development/20-offboarding-whatif-execution.png) |
| OFF-E05 | Independent WhatIf verification | [Screenshot 21](../screenshots/03-automation-development/21-offboarding-whatif-verification.png) |
| OFF-E06 | Automated benchmark execution | [Screenshot 22](../screenshots/03-automation-development/22-offboarding-benchmark-execution.png) |
| OFF-E07 | Independent account verification | [Screenshot 23](../screenshots/03-automation-development/23-offboarding-independent-account-verification.png) |
| OFF-E08 | Independent configuration verification | [Screenshot 24](../screenshots/03-automation-development/24-offboarding-independent-configuration-verification.png) |
| OFF-E09 | Reusable verification execution | [Screenshot 25](../screenshots/03-automation-development/25-offboarding-reusable-verification-execution.png) |

Total offboarding evidence screenshots: 9

Total automation development screenshots: 25

Total project screenshots at this checkpoint: 83

---

## 19. Conclusion

The standard automated employee offboarding solution was successfully
developed, deployed, and functionally verified within the isolated
Active Directory laboratory.

The solution successfully disabled all nine employee accounts during
the initial automated benchmark while preserving all selected account
configuration properties.

The automated offboarding benchmark completed in 1.33 seconds compared
with the manual baseline of 258 seconds, representing a measured
processing time reduction of 99.48%.

Independent configuration verification confirmed that all nine employee
accounts remained present and disabled, with all 135 configuration
checks passing.

The reusable independent verification script subsequently reproduced
the successful verification results.

The standard automated onboarding and offboarding benchmarks collectively
demonstrated a measured processing time reduction of 96.05%, with final
independent verification confirming 100% employee accuracy for both
standard automated cohorts.

The standard offboarding results satisfy the measured performance
and accuracy objectives established for the valid employee dataset.

The remaining negative, organizational unit restriction, and explicit
confirmation tests must be completed before final project acceptance.

---

## 20. Document Revision History

| Version | Date | Description | Author |
|---|---|---|---|
| 1.0.0 | November 29, 2026 | Initial automated offboarding benchmark and independent verification results | Kyle Sowers |

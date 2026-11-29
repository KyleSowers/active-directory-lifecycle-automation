
# Manual Employee Lifecycle Benchmark Results

## 1. Purpose

The purpose of this benchmark was to establish a measurable performance baseline for traditional employee onboarding and offboarding using Active Directory Users and Computers (ADUC).

The results will be used to evaluate the effectiveness of the proposed PowerShell automation solution and determine whether it achieves the project's performance and accuracy objectives.

## 2. Benchmark Environment

| Component | Configuration |
|---|---|
| Benchmark Date | November 29, 2026 |
| Physical Host | Desktop PC |
| Host Processor | Intel Core Ultra 5 225F |
| Host Memory | 16 GB DDR5 |
| Virtualization Platform | Oracle VirtualBox 7.2.22 |
| Virtual Machine | DC01 |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Virtual Processors | 4 |
| Virtual Memory | 6 GB |
| Active Directory Domain | corp.example.test |
| Administration Tool | Active Directory Users and Computers |
| Verification Tool | Windows PowerShell |
| Timing Method | Manual stopwatch |
| Employee Data | Fictional test records |

## 3. Benchmark Methodology

### 3.1 Dataset Selection

Separate employee datasets were established for manual and automated administration to prevent account conflicts and preserve testing evidence.

| Dataset | Employee IDs | Records |
|---|---|---:|
| Manual Onboarding | EMP010–EMP018 | 9 |
| Manual Offboarding | EMP010–EMP018 | 9 |
| Automated Onboarding | EMP001–EMP009 | 9 |
| Automated Offboarding | EMP001–EMP009 | 9 |

Both standard employee populations contain equivalent workloads consisting of three IT employees, three HR employees, and three Sales employees.

### 3.2 Timing Boundaries

The benchmark measured elapsed time from the beginning of employee request processing through final account verification.

Included activities:

- Reading employee requests.
- Locating or creating employee accounts.
- Configuring required account attributes.
- Verifying employee identities.
- Assigning appropriate organizational units.
- Configuring account status and password requirements.
- Correcting errors identified during processing.
- Performing final account verification.

Excluded activities:

- Physical host and virtual machine startup.
- Administrator authentication.
- Opening administrative tools.
- Dataset preparation.
- Practice account creation and removal.
- Screenshot collection.
- Project documentation.

A practice onboarding operation was completed before the timed benchmark to establish familiarity with the manual procedure. The practice account was removed before formal testing began.

## 4. Manual Onboarding Benchmark

### 4.1 Procedure

Employee accounts were manually created using Active Directory Users and Computers.

Each account required the following configuration:

- First name.
- Last name.
- Display name.
- Employee ID.
- Security Account Manager account name.
- User Principal Name.
- Department.
- Job title.
- Departmental organizational unit.
- Enabled account status.
- Password change requirement at next logon.

PowerShell was used to retrieve account attributes for final manual verification.

### 4.2 Performance Results

| Metric | Result |
|---|---:|
| Requested Employee Accounts | 9 |
| Successfully Created Accounts | 9 |
| Failed Account Creation Operations | 0 |
| Total Processing Time | 19 minutes, 08 seconds |
| Total Processing Time (Seconds) | 1,148 |
| Average Time per Employee (Seconds) | 127.56 |
| Account Creation Success Rate | 100% |
| Identified Post-Benchmark Discrepancies | 1 |
| Original Dataset Record Accuracy | 88.89% |

### 4.3 Employee Account Results

| Employee ID | Employee Name | Username | Department | Creation Result |
|---|---|---|---|---|
| EMP010 | Christopher Walker | cwalker | IT | Successful |
| EMP011 | Lauren Parker | lparker | IT | Successful |
| EMP012 | Matthew Evans | mevans | IT | Successful |
| EMP013 | Olivia Cooper | ocooper | HR | Successful |
| EMP014 | Andrew Philips | aphilips | HR | Created with discrepancy |
| EMP015 | Natalie Stewart | nstewart | HR | Successful |
| EMP016 | Joshua Morris | jmorris | Sales | Successful |
| EMP017 | Rebecca Rogers | rrogers | Sales | Successful |
| EMP018 | Kevin Cook | kcook | Sales | Successful |

### 4.4 Identified Data Discrepancy

Following the timed onboarding benchmark, a spelling discrepancy was identified for employee EMP014.

| Attribute | Original Dataset | Created Account |
|---|---|---|
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |

Both manual employee datasets were subsequently updated to match the created Active Directory account.

Affected files:

- `data/employees-manual-baseline.csv`
- `data/employees-manual-offboarding.csv`

The correction occurred outside the measured benchmark period. The original processing time was retained without adjustment.

Although all nine accounts were successfully created, eight of nine records matched the original dataset without an identified discrepancy. Therefore, the original record-level accuracy was 88.89%.

The subsequent dataset correction established consistency between the revised employee records and Active Directory but did not retroactively eliminate the original manual entry error.

This discrepancy demonstrates a potential limitation of manual account administration and reinforces the value of consistent, data-driven automation.

## 5. Manual Offboarding Benchmark

### 5.1 Procedure

Before offboarding, all nine manually created employee accounts were verified to exist and be enabled.

The administrator performed the following activities using Active Directory Users and Computers:

1. Located the employee account.
2. Verified the username.
3. Verified the employee ID.
4. Disabled the account.
5. Acknowledged the confirmation message.
6. Performed final account status verification.

Employee accounts were retained in their original organizational units.

No accounts were deleted, and no group memberships, passwords, or organizational unit assignments were intentionally modified.

### 5.2 Performance Results

| Metric | Result |
|---|---:|
| Requested Offboarding Operations | 9 |
| Successfully Disabled Accounts | 9 |
| Failed Offboarding Operations | 0 |
| Total Processing Time | 4 minutes, 18 seconds |
| Total Processing Time (Seconds) | 258 |
| Average Time per Employee (Seconds) | 28.67 |
| Offboarding Success Rate | 100% |
| Reported Discrepancies | 0 |
| Employee Accounts Retained | 9 |

### 5.3 Employee Account Results

| Employee ID | Username | Department | Final Account Status |
|---|---|---|---|
| EMP010 | cwalker | IT | Disabled |
| EMP011 | lparker | IT | Disabled |
| EMP012 | mevans | IT | Disabled |
| EMP013 | ocooper | HR | Disabled |
| EMP014 | aphilips | HR | Disabled |
| EMP015 | nstewart | HR | Disabled |
| EMP016 | jmorris | Sales | Disabled |
| EMP017 | rrogers | Sales | Disabled |
| EMP018 | kcook | Sales | Disabled |

## 6. Consolidated Manual Benchmark Results

| Performance Metric | Onboarding | Offboarding | Combined |
|---|---:|---:|---:|
| Requested Operations | 9 | 9 | 18 |
| Successful Operations | 9 | 9 | 18 |
| Processing Time (Seconds) | 1,148 | 258 | 1,406 |
| Processing Time (MM:SS) | 19:08 | 04:18 | 23:26 |
| Average Time per Operation (Seconds) | 127.56 | 28.67 | 78.11 |
| Operation Success Rate | 100% | 100% | 100% |
| Identified Discrepancies | 1 | 0 | 1 |

Operation success represents whether the requested account creation or disabling operation was completed. It does not independently establish complete attribute accuracy.

## 7. Automation Performance Targets

The project requires a minimum 50% reduction in employee lifecycle processing time.

### 7.1 Performance Improvement Formula

```text
Processing Time Reduction (%) =
((Manual Processing Time - Automated Processing Time)
 / Manual Processing Time) × 100
```

### 7.2 Maximum Acceptable Automated Processing Times

| Process | Manual Baseline | Maximum Automated Time | Required Reduction |
|---|---:|---:|---:|
| Onboarding | 1,148 seconds | 574 seconds | 50% |
| Offboarding | 258 seconds | 129 seconds | 50% |
| Combined | 1,406 seconds | 703 seconds | 50% |

Automated processing times must include equivalent account configuration and verification activities.

### 7.3 Automation Accuracy Targets

| Evaluation Criterion | Target |
|---|---:|
| Successful Valid Onboarding Requests | 100% |
| Required Onboarding Attribute Accuracy | 100% |
| Organizational Unit Placement Accuracy | 100% |
| Successful Valid Offboarding Requests | 100% |
| Correct Offboarding Account Identification | 100% |
| Account Retention Following Offboarding | 100% |

Automated performance and accuracy results remain pending implementation and testing.

## 8. Supporting Evidence

| Evidence | Description |
|---|---|
| [01 - Manual Onboarding IT](../screenshots/04-manual-baseline/01-manual-onboarding-it.png) | IT employee account creation |
| [02 - Manual Onboarding HR](../screenshots/04-manual-baseline/02-manual-onboarding-hr.png) | HR employee account creation |
| [03 - Manual Onboarding Sales](../screenshots/04-manual-baseline/03-manual-onboarding-sales.png) | Sales employee account creation |
| [04 - Onboarding Verification Part 1](../screenshots/04-manual-baseline/04-manual-onboarding-verification-part1.png) | Employee attribute verification |
| [05 - Onboarding Verification Part 2](../screenshots/04-manual-baseline/05-manual-onboarding-verification-part2.png) | Continued employee attribute verification |
| [06 - Offboarding Pre-Validation](../screenshots/04-manual-baseline/06-manual-offboarding-pre-validation.png) | Enabled account status before offboarding |
| [07 - Manual Offboarding IT](../screenshots/04-manual-baseline/07-manual-offboarding-it.png) | Disabled IT employee accounts |
| [08 - Manual Offboarding HR](../screenshots/04-manual-baseline/08-manual-offboarding-hr.png) | Disabled HR employee accounts |
| [09 - Manual Offboarding Sales](../screenshots/04-manual-baseline/09-manual-offboarding-sales.png) | Disabled Sales employee accounts |
| [10 - Offboarding Verification](../screenshots/04-manual-baseline/10-manual-offboarding-verification.png) | Final disabled account status verification |

## 9. Benchmark Limitations

- Testing was conducted within an isolated Active Directory laboratory.
- All employee records were fictional.
- Each manual benchmark consisted of one measured execution.
- Processing times reflect one administrator's interaction with ADUC.
- Stopwatch measurements were manually recorded.
- A post-benchmark onboarding discrepancy was identified and resolved through a dataset revision.
- The additional time associated with the post-benchmark correction was not included in the recorded onboarding time.
- Results should not be interpreted as statistically representative of every enterprise environment.

These limitations will be considered when evaluating the effectiveness of the automated solution.

## 10. Benchmark Conclusion

The manual benchmarking phase established a combined employee lifecycle processing baseline of 1,406 seconds across 18 requested account operations.

All nine onboarding accounts were successfully created, and all nine offboarding accounts were reported successfully disabled.

The onboarding benchmark identified a manual data-entry discrepancy, demonstrating the potential for inconsistent account attributes during traditional administration.

The measured results provide a quantitative foundation for evaluating the proposed PowerShell automation solution against the project's performance and accuracy objectives.

## 11. Evaluation Status

| Evaluation Activity | Status |
|---|---|
| Manual Onboarding Benchmark | Complete |
| Manual Offboarding Benchmark | Complete |
| Manual Performance Baseline | Established |
| Manual Screenshot Evidence | Collected |
| Automated Onboarding Benchmark | Pending |
| Automated Offboarding Benchmark | Pending |
| Error Handling Validation | Pending |
| Comparative Performance Evaluation | Pending |
| Final Project Acceptance | Pending |

---

**Benchmark Date:** November 29, 2026

**Last Updated:** November 29, 2026

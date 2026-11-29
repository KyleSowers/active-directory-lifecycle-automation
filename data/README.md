
# Employee Test Datasets

## Purpose

This directory contains fictional employee datasets used to develop, test, and evaluate the Active Directory employee lifecycle automation solution.

The datasets simulate employee onboarding and offboarding requests submitted by a human resources department within a fictional organization.

All employee information is fictional. No production employee information, credentials, or organizational data is included.

## Dataset Inventory

| File | Records | Purpose |
|---|---:|---|
| employees-onboarding.csv | 9 | Automated onboarding |
| employees-offboarding.csv | 9 | Automated offboarding |
| employees-manual-baseline.csv | 9 | Manual onboarding benchmark |
| employees-manual-offboarding.csv | 9 | Manual offboarding benchmark |
| employees-onboarding-errors.csv | 5 | Onboarding error-handling tests |
| employees-offboarding-errors.csv | 5 | Offboarding error-handling tests |
| **Total** | **46** | **Employee lifecycle test requests** |

## Onboarding Data Schema

| Field | Description | Example |
|---|---|---|
| EmployeeID | Unique employee identifier | EMP001 |
| FirstName | Employee first name | James |
| LastName | Employee last name | Mitchell |
| Username | Active Directory account username | jmitchell |
| Department | Departmental OU assignment | IT |
| JobTitle | Employee position | Systems Analyst |

## Offboarding Data Schema

| Field | Description | Example |
|---|---|---|
| EmployeeID | Employee identity verification | EMP001 |
| Username | Active Directory account identifier | jmitchell |
| Reason | Reason for account deactivation | Voluntary Separation |

## Active Directory Attribute Mapping

| CSV Field | Active Directory Attribute |
|---|---|
| EmployeeID | EmployeeID |
| FirstName | GivenName |
| LastName | Surname |
| Username | SamAccountName |
| Department | Department |
| JobTitle | Title |

The automation will derive the DisplayName and UserPrincipalName from the supplied employee information.

New accounts will be configured as enabled and require a password change at the next logon.

## Departmental Organizational Unit Mapping

| Department | Distinguished Name |
|---|---|
| IT | OU=IT,DC=corp,DC=example,DC=test |
| HR | OU=HR,DC=corp,DC=example,DC=test |
| Sales | OU=Sales,DC=corp,DC=example,DC=test |

## Manual and Automated Benchmark Design

Separate employee datasets are used to prevent account conflicts between manual and automated testing.

Both datasets contain equivalent employee attributes and departmental distributions.

| Test Condition | Manual | Automated |
|---|---:|---:|
| Onboarding requests | 9 | 9 |
| Offboarding requests | 9 | 9 |
| IT employees | 3 | 3 |
| HR employees | 3 | 3 |
| Sales employees | 3 | 3 |
| Onboarding CSV fields | 6 | 6 |
| Offboarding CSV fields | 3 | 3 |

This design supports a controlled comparison of manual and automated account management processing times.

### Employee Population Assignment

| Employee Population | Employee IDs | Status |
|---|---|---|
| Standard Automated Testing | EMP001–EMP009 | Reserved for automation |
| Manual Benchmark Testing | EMP010–EMP018 | Complete |
| Additional Onboarding Error Tests | EMP019–EMP022 | Reserved for error testing |

Error-handling datasets also reference existing employee identifiers and intentionally nonexistent accounts to validate exception handling.

## Error-Handling Test Scenarios

### Onboarding

| Scenario | Expected Behavior |
|---|---|
| Invalid department | Reject request |
| Missing username | Reject request |
| Missing job title | Reject request |
| Existing employee account | Skip duplicate account |
| Valid employee following invalid requests | Create account successfully |

### Offboarding

| Scenario | Expected Behavior |
|---|---|
| Nonexistent account | Reject request |
| Missing username | Reject request |
| Employee ID mismatch | Reject request |
| Previously disabled account | Skip account |
| Valid active account | Disable account successfully |

Error-handling tests must follow the standard automated onboarding and offboarding tests to establish the required account conditions.

The valid employee created during onboarding error testing must remain active until the offboarding error test.

## Dataset Validation Results

**Validation Date:** November 29, 2026

**Validation Tool:** Windows PowerShell 5.1

| Validation | Expected | Actual | Status |
|---|---:|---:|---|
| CSV datasets | 6 | 6 | Passed |
| Total request records | 46 | 46 | Passed |
| Standard onboarding records | 18 | 18 | Passed |
| Unique employee identifiers | 18 | 18 | Passed |
| Unique usernames | 18 | 18 | Passed |
| IT employees | 6 | 6 | Passed |
| HR employees | 6 | 6 | Passed |
| Sales employees | 6 | 6 | Passed |
| Standard offboarding requests | 18 | 18 | Passed |
| Automated matching records | 9 | 9 | Passed |
| Manual matching records | 9 | 9 | Passed |
| Invalid standard departments | 0 | 0 | Passed |
| Incomplete standard employee records | 0 | 0 | Passed |

The intentionally invalid error-handling datasets are excluded from standard employee data integrity checks.

These results represent the initial dataset validation performed before manual benchmarking.

## Manual Benchmark Dataset Revision

**Revision Date:** November 29, 2026

Following the manual employee onboarding benchmark, a spelling discrepancy was identified for employee EMP014.

| Attribute | Original Value | Revised Value |
|---|---|---|
| Employee ID | EMP014 | EMP014 |
| First Name | Andrew | Andrew |
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |
| Department | HR | HR |
| Job Title | Recruiter | Recruiter |

### Affected Datasets

- `employees-manual-baseline.csv`
- `employees-manual-offboarding.csv`

Both datasets were updated to match the existing Active Directory account.

The revised employee ID and username were subsequently verified for consistency across both files.

### Impact Assessment

- No employee records were added or removed.
- Employee identifiers remained unchanged.
- Departmental distribution remained unchanged.
- Dataset schemas remained unchanged.
- The automated employee datasets were unaffected.
- The original manual onboarding processing time was retained.
- The dataset correction occurred outside the timed onboarding benchmark.
- The original onboarding discrepancy remains documented in the benchmark results.
- The revised datasets were used for subsequent manual offboarding.

The revised EMP014 record was verified across both affected CSV files. The initial full-dataset validation results remain documented separately above.

## Manual Benchmark Results

**Benchmark Date:** November 29, 2026

| Performance Metric | Onboarding | Offboarding |
|---|---:|---:|
| Employee Records Processed | 9 | 9 |
| Successful Account Operations | 9 | 9 |
| Processing Time (MM:SS) | 19:08 | 04:18 |
| Processing Time (Seconds) | 1,148 | 258 |
| Average Time per Employee (Seconds) | 127.56 | 28.67 |
| Operation Success Rate | 100% | 100% |
| Identified Discrepancies | 1 | 0 |
| Benchmark Status | Complete | Complete |

The combined manual employee lifecycle processing time was 1,406 seconds, or 23 minutes and 26 seconds.

The original manual onboarding record-level accuracy was 88.89%, based on the one identified discrepancy among nine employee records and the reported verification results.

Successful account creation does not necessarily demonstrate complete attribute accuracy.

All nine manual benchmark employee accounts were subsequently reported successfully disabled and retained within their respective organizational units.

The manual benchmark datasets will be retained to preserve testing evidence and support comparative performance evaluation.

## Automation Performance Targets

| Process | Manual Baseline (Seconds) | Maximum Automated Time (Seconds) | Required Reduction |
|---|---:|---:|---:|
| Onboarding | 1,148 | 574 | 50% |
| Offboarding | 258 | 129 | 50% |
| Combined | 1,406 | 703 | 50% |

Automated processing times must include equivalent account processing and final verification activities.

The automated onboarding, automated offboarding, and error-handling datasets remain reserved for subsequent PowerShell automation testing.

Automated performance and accuracy results remain pending.

## Security Considerations

- All employee records are fictional.
- Passwords are not stored in CSV files.
- Credentials must not be committed to the repository.
- Offboarding requests require employee identity verification.
- Employee accounts are disabled rather than permanently deleted.
- Testing is restricted to the isolated Active Directory lab.
- Manual benchmark accounts are retained to preserve testing evidence.
- Dataset revisions are documented to maintain traceability.
- Original benchmark results are preserved when post-benchmark corrections occur.

## Supporting Evidence

### Dataset Preparation and Validation

- [Employee Dataset Inventory](../screenshots/03-automation-development/01-employee-dataset-inventory.png)
- [Employee Dataset Integrity Validation](../screenshots/03-automation-development/02-employee-dataset-integrity-validation.png)

### Manual Benchmark Evidence

- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Manual Benchmark Screenshot Evidence](../screenshots/04-manual-baseline/README.md)
- [Manual Onboarding Verification - Part 1](../screenshots/04-manual-baseline/04-manual-onboarding-verification-part1.png)
- [Manual Onboarding Verification - Part 2](../screenshots/04-manual-baseline/05-manual-onboarding-verification-part2.png)
- [Manual Offboarding Pre-Validation](../screenshots/04-manual-baseline/06-manual-offboarding-pre-validation.png)
- [Manual Offboarding Verification](../screenshots/04-manual-baseline/10-manual-offboarding-verification.png)

### Related Project Documentation

- [Project Overview](../README.md)
- [Implementation Journal](../docs/implementation-journal.md)
- [Project Requirements](../docs/project-requirements.md)

## Implementation Status

| Activity | Status |
|---|---|
| Dataset Design | Complete |
| Dataset Creation | Complete |
| Initial Dataset Integrity Validation | Passed |
| Manual Onboarding Benchmark | Complete |
| Post-Benchmark Dataset Revision | Complete |
| Revised EMP014 Record Verification | Passed |
| Manual Offboarding Benchmark | Complete |
| Manual Performance Baseline | Established |
| Automated Onboarding Execution | Pending |
| Automated Offboarding Execution | Pending |
| Error-Handling Execution | Pending |
| Automated Attribute Accuracy Validation | Pending |
| Comparative Performance Evaluation | Pending |
| Final Project Acceptance | Pending |

Dataset validation established the initial integrity of the standard input records.

Manual benchmarking subsequently established measurable account creation and disabling results, including an identified manual data-entry discrepancy.

The effectiveness of the PowerShell automation solution will be determined through subsequent functional testing, error-handling validation, attribute verification, and comparative performance evaluation.

---

**Last Updated:** November 29, 2026

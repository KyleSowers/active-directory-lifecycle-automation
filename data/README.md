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

## Security Considerations

- All employee records are fictional.
- Passwords are not stored in CSV files.
- Credentials must not be committed to the repository.
- Offboarding requests require employee identity verification.
- Employee accounts will be disabled rather than permanently deleted.
- Testing is restricted to the isolated Active Directory lab.

## Supporting Evidence

- [Employee Dataset Inventory](../screenshots/03-automation-development/01-employee-dataset-inventory.png)
- [Employee Dataset Integrity Validation](../screenshots/03-automation-development/02-employee-dataset-integrity-validation.png)

## Implementation Status

- Dataset design: Complete
- Dataset creation: Complete
- Dataset integrity validation: Passed
- Manual benchmarking: Pending
- Automation execution: Pending
- Error-handling execution: Pending
- Performance evaluation: Pending

Dataset validation confirms the integrity of the standard input records. It does not yet establish successful Active Directory account creation, deactivation, or automation performance.
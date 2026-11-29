
# Manual Employee Lifecycle Benchmark Evidence

## 1. Purpose

This directory contains screenshot evidence supporting the manual employee onboarding and offboarding benchmarks conducted using Active Directory Users and Computers (ADUC).

These benchmarks establish the performance baseline against which the PowerShell automation solution will be evaluated.

## 2. Testing Environment

| Component | Configuration |
|---|---|
| Benchmark Date | November 29, 2026 |
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Active Directory Domain | corp.example.test |
| Administration Tool | Active Directory Users and Computers |
| Verification Tool | Windows PowerShell |
| Organizational Units | IT, HR, Sales |
| Employee Population | EMP010–EMP018 |
| Employee Records | 9 fictional employees |

## 3. Evidence Index

### 3.1 Manual Employee Onboarding

| ID | Screenshot | Description |
|---|---|---|
| 01 | [Manual Onboarding - IT](01-manual-onboarding-it.png) | Three manually created IT employee accounts within the IT organizational unit. |
| 02 | [Manual Onboarding - HR](02-manual-onboarding-hr.png) | Three manually created HR employee accounts within the HR organizational unit. |
| 03 | [Manual Onboarding - Sales](03-manual-onboarding-sales.png) | Three manually created Sales employee accounts within the Sales organizational unit. |
| 04 | [Manual Onboarding Verification - Part 1](04-manual-onboarding-verification-part1.png) | PowerShell output displaying employee account attributes and configuration. |
| 05 | [Manual Onboarding Verification - Part 2](05-manual-onboarding-verification-part2.png) | Continued PowerShell output supporting employee account verification. |

### 3.2 Manual Employee Offboarding

| ID | Screenshot | Description |
|---|---|---|
| 06 | [Manual Offboarding Pre-Validation](06-manual-offboarding-pre-validation.png) | PowerShell output confirming that all nine employee accounts existed and were enabled before offboarding. |
| 07 | [Manual Offboarding - IT](07-manual-offboarding-it.png) | Three disabled IT employee accounts retained within the IT organizational unit. |
| 08 | [Manual Offboarding - HR](08-manual-offboarding-hr.png) | Three disabled HR employee accounts retained within the HR organizational unit. |
| 09 | [Manual Offboarding - Sales](09-manual-offboarding-sales.png) | Three disabled Sales employee accounts retained within the Sales organizational unit. |
| 10 | [Manual Offboarding Verification](10-manual-offboarding-verification.png) | Final PowerShell verification of employee account status, identity, and organizational unit placement. |

## 4. Benchmark Results

| Performance Metric | Onboarding | Offboarding |
|---|---:|---:|
| Requested Operations | 9 | 9 |
| Successful Operations | 9 | 9 |
| Processing Time | 19m 08s | 4m 18s |
| Processing Time (Seconds) | 1,148 | 258 |
| Average Time per Employee (Seconds) | 127.56 | 28.67 |
| Operation Success Rate | 100% | 100% |
| Identified Discrepancies | 1 | 0 |

### Combined Manual Baseline

| Metric | Result |
|---|---:|
| Total Account Operations | 18 |
| Total Successful Operations | 18 |
| Combined Processing Time | 23m 26s |
| Combined Processing Time (Seconds) | 1,406 |
| Average Time per Operation (Seconds) | 78.11 |

Processing times were recorded using a manual stopwatch. Screenshot collection was excluded from the measured processing times.

## 5. Data Integrity Observation

Following the manual onboarding benchmark, a spelling discrepancy was identified for employee EMP014.

| Attribute | Original Dataset | Created Account |
|---|---|---|
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |

The manual onboarding and offboarding CSV datasets were subsequently updated to match the existing Active Directory account.

The original onboarding processing time was retained. The dataset correction occurred outside the timed benchmark.

All nine employee accounts were successfully created; however, one account contained an identified discrepancy against the original dataset.

Based on the reported verification results, the original onboarding record-level accuracy was 88.89%.

This observation demonstrates the importance of consistent input processing and automated attribute validation.

## 6. Validation Summary

| Validation Activity | Result |
|---|---|
| Manual Employee Account Creation | 9/9 Successful |
| IT Employee Account Creation | 3/3 Successful |
| HR Employee Account Creation | 3/3 Successful |
| Sales Employee Account Creation | 3/3 Successful |
| Original Onboarding Record Accuracy | 88.89% |
| Revised Dataset Consistency | Confirmed |
| Pre-Offboarding Enabled Accounts | 9/9 |
| Manual Employee Account Disabling | 9/9 Successful |
| Employee Account Retention | 9/9 |
| Offboarding Discrepancies | None Reported |
| Manual Performance Baseline | Established |
| Screenshot Evidence Inventory | 10/10 Files Present |

## 7. Technical Competencies Demonstrated

- Active Directory user account administration.
- Organizational unit management.
- Employee identity verification.
- User account attribute configuration.
- Password policy configuration at the account level.
- Employee account disabling.
- PowerShell-based account verification.
- Data integrity assessment.
- Performance benchmarking.
- Technical evidence collection.
- Documentation of identified discrepancies.

## 8. Evidence Collection Standards

- All employee records are fictional.
- All activities were conducted within an isolated laboratory environment.
- Passwords and authentication credentials are excluded from the evidence.
- Screenshots are organized in chronological order.
- Screenshot collection was performed outside the timed benchmark.
- Manual processing times are administrator-reported measurements.
- Identified discrepancies are documented rather than omitted from the evaluation.
- Successful account operations are distinguished from complete record accuracy.

## 9. Related Project Documentation

- [Project Overview](../../README.md)
- [Manual Benchmark Results](../../testing/manual-baseline-results.md)
- [Implementation Journal](../../docs/implementation-journal.md)
- [Project Requirements](../../docs/project-requirements.md)
- [Employee Dataset Documentation](../../data/README.md)
- [Manual Onboarding Dataset](../../data/employees-manual-baseline.csv)
- [Manual Offboarding Dataset](../../data/employees-manual-offboarding.csv)
- [Desktop Infrastructure Evidence](../02-desktop-infrastructure/README.md)
- [Automation Development Evidence](../03-automation-development/README.md)

## 10. Implementation Status

| Activity | Status |
|---|---|
| Manual Onboarding Benchmark | Complete |
| Manual Offboarding Benchmark | Complete |
| Manual Evidence Collection | Complete |
| Manual Performance Baseline | Established |
| PowerShell Onboarding Automation | Pending |
| PowerShell Offboarding Automation | Pending |
| Automated Performance Benchmark | Pending |
| Comparative Performance Evaluation | Pending |

---

**Evidence Collection Date:** November 29, 2026

**Last Updated:** November 29, 2026

**Total Screenshots:** 10

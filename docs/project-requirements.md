# Project Requirements


## 1. Purpose

The purpose of this project is to develop and evaluate an automated employee onboarding and off-boarding solution using PowerShell and Active Directory Domain Services (AD DS).

The solution will reduce repetitive administrative tasks, improve account management consistency, and reduce security risks associated with manual account managment.


## 2. Business Requirements

| ID | Requirement |
|---|---|
| BR-01 | Reduce the time required to create employee accounts. |
| BR-02 | Reduce the time required to disable employee accounts. |
| BR-03 | Improve account management accuracy and consistency. |
| BR-04 | Reduce security risks associated with active accounts belonging to former employees. |
| BR-05 | Implement the solution without additional software or hardware expenses. |
| BR-06 | Maintain compatibility with an existing Widows-based Active Directory environment. |


## 3. Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | Import employee information from a CSV file. |
| FR-02 | Create employee accounts in Active Directory using PowerShell. |
| FR-03 | Assign employee accounts to the appropriate departmental organizational unit. |
| FR-04 | Locate existing employee accounts using unique usernames. |
| FR-05 | Disable specified employee accounts during offboarding. |
| FR-06 | Provide confirmation of successful account management operations. |
| FR-07 | Provide error messages when account management operations fail. |
| FR-08 | Verify account creation, organizational unit placement, and account status. |


## 4. Nonfunctional Requirements

Nonfunctional requirements define how the solution should operate.

| ID | Category | Requirement |
|---|---|---|
| NFR-01 | Performance | Reduce average processing time by at least 50% compared to manual proceedures. |
| NFR-02 | Accuracy | Correctly create and assign 100% of valid onboarding test records. |
| NFR-03 | Reliability | Correctly disable 100% of valid off-boarding requests. |
| NFR-04 | Security | Prevent credentials and sensitive information from being stored in the repository. |
| NFR-05 | Maintainability | Use readable, documented PowerShell scripts. |
| NFR-06 | Usability | Provide clear execution instructions and operation results. |
| NFR-07 | Cost | Maintain a zero-dollar additional implementation budget. |
| NFR-08 | Reproducibility | Document the environment, configuration, and implementation procedures. |


## 5. Technical Requirements

### Host Environment

- HP Laptop
- Intel Core i3-1125G4 processor
- x64 processor architecture
- 8 GB physical memory
- 256 GB NVMe SSD
- 147 GB available storage at initial assessment
- Windows 11 Home 25H2
- Hardware virtualization enabled

### Planned Virtual Environment

- Oracle VirtualBox
- Windows Server 2022 Standard Evaluation
- Desktop Experience installation
- 2 virtual CPUs
- 4 GB virtual memory
- 80 GB dynamically allocated virtual disk
- Active Directory Domain Services
- Domain Name System (DNS)
- Windows PowerShell
- Active Directory PowerShell module


## 6. Project Scope

### In Scope

- Windows Server virtual machine configuration
- Active Directory installation and configuration
- DNS configuration required for Active Directory
- Departmental organizational unit creation
- Fictional employee CSV data
- PowerShell onboarding automation
- PowerShell off-boarding automation
- Basic error handling
- Account management validation
- Manual and automated performance testing
- Technical documentation
- Version control

### Out of Scope

- Production infrastructure deployment
- Microsoft Entra ID integration
- Microsoft Intune integration
- Microsoft 365 license management
- Hybrid identity management
- Human resources information system integration
- Graphical user interface development
- Permanent employee account deletion
- Automated email notifications


## 7. Project Constraints

- No additional financial investment.
- Limited host memory and processing resources.
- Development and testing must occur within an isolated lab environment.
- Only fictional employee information may be used.
- No production systems may be modified.
- Implementation must remain aligned with the original project objectives.
- Windows Server evaluation licensing limits the duration of the lab installation.


## 8. Project Deliverables

| ID | Deliverables |
|---|---|
| D-01 | Configured Windows Server virtual machine |
| D-02 | Documented Active Directory organizational unit structure |
| D-03 | Employee onboarding PowerShell script |
| D-04 | Employee off-boarding PowerShell script |
| D-05 | Sample employee CSV files |
| D-06 | Account management test results |
| D-07 | Manual versus automated performance comparison |
| D-08 | System architecture and workflow diagrams |
| D-09 | Implementation and troubleshooting documentation |
| D-10 | Final project evaluation |


## 9. Acceptance Criteria

| ID | Acceptance Criteria | Target |
|---|---|---|
| AC-01 | Reduction in average account management processing time | At least 50% |
| AC-02 | Valid employee accounts created with correct usernames and organizational unit placement | 100% |
| AC-03 | Valid off-boarding requests resulting in the correct accounts being disabled | 100% |

### Evaluation Method

Manual onboarding and off-boarding operations will be times to establish baseline measurements.

Comparable operations will then be performed using the automated PowerShell scripts.

Processing time reduction will be calculated using the following formula:

Time Reduction (%) = ((Manual Time - Automated Time) / Manual Time) * 100

Account accuracy will be calculated using the following formula:

Accuracy (%) = (Correctly Processed Valid Records / Total Valid Records) * 100

Initial test results and retest results will be documented separately.

Actual results will be compared against the established acceptance criteria to determine project success.


## 10. Requirements Status

All requirements are pending implementation and validation.

Any changes to the requirements, technical environment, or project scope will be recorded in the implementation journal.

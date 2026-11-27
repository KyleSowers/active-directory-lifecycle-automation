# Project Requirements


## 1. Purpose

The purpose of this project is to develop and evaluate an automated employee onboarding and offboarding solution using PowerShell and Active Directory Domain Services (AD DS).

The solution will reduce repetitive administrative tasks, improve account management consistency, and reduce security risks associated with manual account management.


## 2. Business Requirements

| ID | Requirement |
|---|---|
| BR-01 | Reduce the time required to create employee accounts. |
| BR-02 | Reduce the time required to disable employee accounts. |
| BR-03 | Improve account management accuracy and consistency. |
| BR-04 | Reduce security risks associated with active accounts belonging to former employees. |
| BR-05 | Implement the solution without additional software or hardware expenses. |
| BR-06 | Maintain compatibility with an existing Windows-based Active Directory environment. |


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
| NFR-01 | Performance | Reduce average processing time by at least 50% compared to manual procedures. |
| NFR-02 | Accuracy | Correctly create and assign 100% of valid onboarding test records. |
| NFR-03 | Reliability | Correctly disable 100% of valid offboarding requests. |
| NFR-04 | Security | Prevent credentials and sensitive information from being stored in the repository. |
| NFR-05 | Maintainability | Use readable, documented PowerShell scripts. |
| NFR-06 | Usability | Provide clear execution instructions and operation results. |
| NFR-07 | Cost | Maintain a zero-dollar additional implementation budget. |
| NFR-08 | Reproducibility | Document the environment, configuration, and implementation procedures. |


## 5. Technical Requirements

### 5.1 Host Environment

| Component | Configuration |
|---|---|
| Physical Host | HP Laptop |
| Processor |  Intel Core i3-1125G4 |
| Processor Architecture | x64 |
| Physical Cores | 4 |
| Logical Processors | 8 |
| Physical Memory | 8 GB DDR4 |
| Memory Speed | 3200 MT/s |
| Memory Form Factor | SODIMM |
| Memory Slots Used | 1 of 2 |
| Storage | 256 GB Samsung NVMe SSD |
| Initial Available Storage | 147 GB |
| Operating System | Windows 11 Home 25H2 |
| Hardware Virtualization | Enabled |


### 5.2 Virtualization Platform

| Component | Configuration |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Version | 7.2.22 |
| Revision | r175245 |
| GUI Framework | Qt 6.8.0 |
| Additional Software Cost | $0 |


### 5.3 Virtual Machine Environment

| Component | Configuration |
|---|---|
| Virtual Machine Name | DC01 |
| Guest Hostname | Automatically generated; DC01 configuration pending |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| Architecture | x64 |
| OS Build | 20348 |
| Virtual CPUs | 2 |
| Virtual Memory | 3072 MB |
| Virtual Disk Capacity | 80 GB |
| Virtual Disk Format | VDI |
| Storage Allocation | Dynamically allocated |
| Storage Controller | SATA |
| Network Adapter | Intel PRO/1000 MT Desktop |
| Current Network Mode | NAT |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| EFI | Disabled |
| Shared Folders | None |

The virtual machine memory allocation was reduced from 4096 MB to 3072 MB following host resource assessments.

The revised configuration was validated through successful operating system installation, Administrator login, and PowerShell system information verification.

A controlled operational stability assessment was completed following host power management adjustments.

The Windows Server virtual machine remained accessible, retained its original boot time during the observation period, and reported no new unexpected shutdown events within the queried validation window.

The virtual machine is considered operationally acceptable for continued infrastructure configuration.

Sustained performance under Active Directory and PowerShell automation workloads remains pending validation.


### 5.4 Required Server Roles and Administration Tools

| Component | Purpose | Status |
|---|---|---|
| Windows Server 2022 | Server operating system | Installed |
| Server Manager | Graphical server administration | Available |
| Windows PowerShell | Command-line administration and automation | Available |
| Active Directory Domain Services | Centralized identity and account management | Pending |
| Domain Name System (DNS) | Active Directory name resolution | Pending |
| Active Directory PowerShell Module | Programmatic Active Directory administration | Pending |
| Active Directory Users and Computers | Graphical directory administration and manual testing | Pending |


### 5.5 Required Active Directory Configuration

The Active Directory environment must support the following:

- A functioning Active Directory domain.
- A configured domain controller.
- DNS functionality required for Active Directory operations.
- Static IP addressing appropriate for the lab network.
- Departmental organizational units for IT, HR, and Sales.
- Fictional employee accounts.
- Unique employee usernames.
- PowerShell-based account creation.
- PowerShell-based account disabling.
- Account status and organizational unit verification.


### 5.6 Network Requirements

- Development and testing must occur within an isolated lab environment.
- The domain controller must use a stable IP address.
- DNS must support Active Directory name resolution.
- The virtual environment must not modify production infrastructure.
- External network access must be limited to legitimate lab requirements, such as operating system updates.
- Network configuration must be documented and validated before automation testing.

The virtual machine currently uses VirtualBox NAT networking. 

The final lab network configuration remains pending implementation and validation.


## 6. Project Scope

### In Scope

- Windows Server virtual machine configuration
- Active Directory installation and configuration
- DNS configuration required for Active Directory
- Departmental organizational unit creation
- Fictional employee CSV data
- PowerShell onboarding automation
- PowerShell offboarding automation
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


### Identified Infrastructure Limitations

Host memory assessments identified limited physical memory availability while operating Windows Server within VirtualBox.

Following resource optimization, the virtual machine memory allocation was reduced from 4096 MB to 3072 MB.

Post-installation host memory utilization was approximately 87%, with approximately 993 MB of available physical memory.

Increased memory compression was also observed.

Host and guest resource utilization will continue to be monitored during Active Directory deployment and automation testing.

Additional hardware purchases have been deferred to maintain the zero-dollar implementation budget.

Two historical Kernel-Power Event ID 41 entries and an Event ID 6008 entry were identified during the initial server health assessment. These events indicate previous unexpected shutdowns but do not establish the underlying cause.

Graceful operating system shutdown and restart procedures will be used during routine administration. Historical system events will be retained, and the environment will be monitored for recurring unexpected shutdowns.


### Host Power Management

The physical host was configured to enter sleep after 10 minutes of inactivity while connected to AC power.

Host power management settings and supported sleep states were investigated using Windows Settings, PowerShell, and Windows system event logs.

The investigation identified Modern Standby activity within the host operating system.

The following configuration changes were implemented:

- Changed the plugged-in power mode from Best Power Efficiency to Balanced.
- Disabled automatic sleep while connected to AC power.
- Retained the 10-minute display timeout while connected to AC power.
- Retained existing battery-powered sleep and display settings.

The revised power configuration was independently verified using the Windows powercfg command-line utility.

A controlled virtual machine stability assessment confirmed that the guest operating system remained accessible and retained its original boot time throughout the observation period.

No new guest Event ID 41 or Event ID 6008 entries were identified within the queried validation window.

Subsequent host event log review identified additional Modern Standby activity. However, no corresponding guest interruption was established.

The infrastructure was accepted for continued project implementation. The underlying cause of the original unexpected shutdown remains unconfirmed.

Host power management and resource utilization will continue to be monitored during subsequent implementation activities.

Supporting evidence and detailed troubleshooting activities are documented in the implementation journal.


## 8. Project Deliverables

| ID | Deliverables |
|---|---|
| D-01 | Configured Windows Server virtual machine |
| D-02 | Documented Active Directory organizational unit structure |
| D-03 | Employee onboarding PowerShell script |
| D-04 | Employee offboarding PowerShell script |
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
| AC-03 | Valid offboarding requests resulting in the correct accounts being disabled | 100% |

### 9.1 Evaluation Method

Manual onboarding and offboarding operations will be timed to establish baseline measurements.

Comparable operations will then be performed using the automated PowerShell scripts.

Manual and automated operations will use comparable employee records and account management  requirements to maintain consistency between test conditions.


### 9.2 Performance Measurement

Processing time reduction will be calculated using the following formula:

Time Reduction (%) = ((Manual Time - Automated Time) / Manual Time) * 100

Manual and automated processing times will be recorded using consistent units of measurement.

Onboarding and offboarding performance results will be documented separately.


### 9.3 Accuracy Measurement

Account accuracy will be calculated using the following formula:

Accuracy (%) = (Correctly Processed Valid Records / Total Valid Records) * 100

Onboarding validation will verify:

- Correct employee account creation.
- Correct username assignment.
- Correct departmental organizational unit placement.

offboarding validation will verify:

- Correct identification of the requested employee account.
- Successful disabling of the requested account.
- Preservation of the account rather than permanent deletion.


### 9.4 Test Documentation

Initial test results and retest results will be documented separately.

Identified failures, corrective actions, and subsequent validation results will be recorded.

Actual results will be compared against the established acceptance criteria to determine project success.


## 10. Requirements Status

**Last Updated:** November 27, 2026


### 10.1 Status Definitions

| Status | Definition |
|---|---|
| Pending | Implementation or validation has not started. |
| In Progress | Implementation or validation activities have started. |
| Met to Date | The requirement is currently satisfied but requires continued monitoring. |
| Passed | Implementation and applicable validation have been completed successfully. |
| Failed | Validation did not satisfy the established requirement. |


### 10.2 Business Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| BR-01 | Pending | Manual versus automated onboarding time comparison |
| BR-02 | Pending | Manual versus automated offboarding time comparison |
| BR-03 | Pending | Account accuracy and consistency testing |
| BR-04 | Pending | Employee account disabling and status verification |
| BR-05 | Met to Date | Implementation cost tracking |
| BR-06 | Pending | Active Directory and PowerShell compatibility testing |


### 10.3 Functional Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| FR-01 | Pending | CSV import testing |
| FR-02 | Pending | Active Directory account creation testing |
| FR-03 | Pending | Organizational unit placement verification |
| FR-04 | Pending | Username-based account lookup testing |
| FR-05 | Pending | Account disabling testing |
| FR-06 | Pending | Successful operation confirmation testing |
| FR-07 | Pending | Error handling and failure testing |
| FR-08 | Pending | Account configuration and status verification |


### 10.4 Nonfunctional Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| NFR-01 | Pending | Processing time reduction calculation |
| NFR-02 | Pending | Onboarding accuracy calculation |
| NFR-03 | Pending | Offboarding accuracy calculation |
| NFR-04 | In Progress | Repository and credential exposure review |
| NFR-05 | Pending | PowerShell script review |
| NFR-06 | Pending | Execution instructions and operation results review |
| NFR-07 | Met to Date | Implementation cost tracking |
| NFR-08 | In Progress | Technical documentation and configuration review |


### 10.5 Infrastructure Validation Status

| **Validation Activity** | **Status** |
|---|---|
| Host Processor Compatibility | Passed |
| Hardware Virtualization Availability | Passed |
| VirtualBox Installation | Passed |
| Virtual Machine Creation | Passed |
| Dynamic Virtual Disk Allocation | Passed |
| Virtual Disk Capacity | Passed |
| Host Memory Optimization | Passed |
| Revised Virtual Memory Configuration | Passed |
| Virtual CPU Configuration | Passed |
| Controlled Virtual Machine Startup | Passed |
| Windows Server Installation | Passed |
| Administrator Login | Passed |
| Server Manager Accessibility | Passed |
| PowerShell Availability | Passed |
| Operating System Configuration Validation | Passed |
| Initial Service Health Assessment | Passed |
| Critical System Event Investigation | In Progress |
| Host Power Management Review | Passed |
| Host Power Configuration Validation | Passed |
| Controlled Guest Stability Assessment | Passed |
| Unexpected Shutdown Event Validation | Passed |
| Operating System Update Verification | Pending |
| Sustained Guest Performance | Pending |
| Server Hostname Configuration | Pending |
| Isolated Lab Network Configuration | Pending |
| Static IP Configuration | Pending |
| Active Directory Installation | Pending |
| DNS Configuration | Pending |
| Organizational Unit Configuration | Pending |
| Active Directory PowerShell Module Validation | Pending |

The initial infrastructure stability assessment satisfied the operational requirements necessary to proceed with server configuration.

Historical unexpected shutdown events remain documented. Their underlying cause has not been conclusively established, and recurrence will be monitored.

Successful initial infrastructure validation does not establish performance or reliability under the planned Active Directory and automation workloads. These conditions will be evaluated during subsequent implementation and testing activities.


### 10.6 Deliverable Status

| ID | Status |
|---|---|
| D-01 | In Progress |
| D-02 | Pending |
| D-03 | Pending |
| D-04 | Pending |
| D-05 | Pending |
| D-06 | Pending |
| D-07 | Pending |
| D-08 | Pending |
| D-09 | In Progress |
| D-10 | Pending |


### 10.7 Acceptance Criteria Status

| ID | Target | Actual Result | Status |
|---|---|---|---|
| AC-01 | At least 50% | Not measured | Pending |
| AC-02 | 100% | Not measured | Pending |
| AC-03 | 100% | Not measured | Pending |


## 11. Configuration Change History

| Change ID | Date | Component | Original Configuration | Revised Configuration | Justification |
|---|---|---|---|---|---|
| CHG-01 | November 25, 2026 | Virtualization Host | Apple MacBook Pro | HP laptop | Eliminate x64 processor emulation requirements. |
| CHG-02 | November 26, 2026 | Virtual Machine Memory | 4096 MB | 3072 MB | Reduce host memory pressure. |
| CHG-03 | November 26, 2026 | Host Operating System Upgrade | Available Windows 11 feature upgrade | Retain Windows 11 Home 25H2 | Maintain a consistent implementation and testing environment. |
| CHG-04 | November 26, 2026 | Host Startup Applications | Nonessential startup applications enabled | Selected nonessential startup applications disabled | Improve physical memory availability for virtualization. |
| CHG-05 | November 27, 2026 | Host AC Power Mode | Best Power Efficiency | Balanced | Support consistent host performance during virtualization. |
| CHG-06 | November 27, 2026 | Host AC Sleep Timeout | 10 minutes | Never | Reduce the risk of inactivity-related virtual machine interruptions. |

These configuration changes do not modify the project's business requirements, functional requirements, nonfunctional requirements, acceptance criteria, or functional scope.

Detailed configuration decisions, troubleshooting activities, and validation results are maintained in the [Implementation Journal](implementation-journal.md).

Any future changes to the requirements, technical environment, or project scope will be documented in the implementation journal and reflected in this document as appropriate.

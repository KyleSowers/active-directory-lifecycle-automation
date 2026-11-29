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

| **Component** | **Configuration** |
|---|---|
| Physical Host | Desktop Workstation |
| System Model | GamingPC |
| Processor | Intel Core Ultra 5 225F |
| Processor Architecture | x64 |
| Physical Cores | 10 |
| Logical Processors | 10 |
| Base Clock Speed | 3.30 GHz |
| Physical Memory | 16 GB DDR5 |
| Memory Speed | 5600 MT/s |
| Memory Form Factor | DIMM |
| Memory Slots Used | 1 of 4 |
| Storage | 1 TB ADATA LEGEND 860 NVMe SSD |
| Initial Available Storage | Approximately 937 GB |
| Operating System | Windows 11 Home |
| Hardware Virtualization | Enabled |

The original HP laptop was replaced with a desktop computer acquired as part of a separately planned personal hardware upgrade.

The desktop provides increased processing, memory, and storage capacity for continued virtualization and infrastructure development.

Hardware specifications and virtualization availability have been verified through PowerShell and Windows Task Manager.

Actual virtualization functionality and sustained workload performance remain pending validation on the new host.


### 5.2 Virtualization Platform

| **Component** | **Configuration** |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Version | 7.2.22 |
| Revision | r175245 |
| Host Operating System | Windows 11 Home |
| Hardware Virtualization | Enabled |
| Installation Status | completed |
| Command-Line Administration | Verified |
| Licensing Cost | $0 |

Oracle VirtualBox remains the selected virtualization platform.

The previous installation was successfully validated on the HP laptop. A new installation will be performed and validated on the desktop workstation.


### 5.3 Virtual Machine Environment

| Component | Specification |
|---|---|
| Virtual Machine Name | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| OS Build | 20348 |
| Architecture | x64 |
| Virtual CPUs | 4 |
| Virtual Memory | 6144 MB |
| Virtual Disk Capacity | 100 GB |
| Virtual Disk Format | VDI |
| Storage Allocation | Dynamic |
| Storage Controller | SATA |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| EFI | Disabled |
| Network Mode | Internal Network |
| Internal Network Name | CorpLab |
| Guest Additions | Installed |
| Clipboard Sharing | Host to Guest |
| Shared Folders | None |
| Deployment Status | Completed |
| Functional Validation | Passed |

The virtual machine was successfully provisioned on the desktop workstation using the revised resource allocation.

Windows Server installation, virtual hardware configuration, dynamic storage allocation, and guest integration were successfully validated.

Historical HP laptop configuration and infrastructure limitations are retained in the implementation journal and original infrastructure evidence directory.


### 5.4 Required Server Roles and Administration Tools

| Component | Purpose | Implementation Status |
|---|---|---|
| Windows Server 2022 | Server operating system | Installed and Validated |
| Server Manager | Graphical server administration | Operational |
| Windows PowerShell | Command-line administration and automation | Operational |
| Active Directory Domain Services | Directory and identity management | Installed and Validated |
| DNS Server | Domain name resolution and service discovery | Installed and Validated |
| Active Directory PowerShell Module | Programmatic Active Directory administration | Installed and Validated |
| Active Directory Users and Computers | Graphical directory administration | Installed and Validated |
| Visual Studio Code | PowerShell script development and documentation | Installed and Validated |
| Microsoft PowerShell Extension | PowerShell development support | Installed - Version 2025.4.0 |
| Windows PowerShell 5.1 | Script development and execution | Installed and Validated |
| Git for Windows | Local source control | Installed - Version 2.56.1.windows.1 |
| GitHub | Remote source control and project documentation | Repository Access Validated |
| Git Credential Manager | Secure GitHub authentication | Configured |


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


#### Implemented Active Directory Configuration

| Component | Verified Configuration |
|---|---|
| Forest Root Domain | corp.example.test |
| NetBIOS Domain Name | CORP |
| Domain Controller | DC01 |
| Fully Qualified Domain Name | DC01.corp.example.test |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Global Catalog | Enabled |
| Writable Domain Controller | Yes |
| DNS Integration | Active Directory Integrated |
| IT Organizational Unit | OU=IT,DC=corp,DC=example,DC=test |
| HR Organizational Unit | OU=HR,DC=corp,DC=example,DC=test |
| Sales Organizational Unit | OU=Sales,DC=corp,DC=example,DC=test |
| Departmental OU Deletion Protection | Enabled |

The Active Directory forest, domain controller, DNS services, and departmental organizational units have been successfully deployed and validated.

Employee account creation, account deactivation, CSV processing, and automated account verification remain pending development and testing.


### 5.6 Network Requirements

- Development and testing must occur within an isolated lab environment.
- The domain controller must use a stable IP address.
- DNS must support Active Directory name resolution.
- The virtual environment must not modify production infrastructure.
- External network access must be limited to legitimate lab requirements, such as operating system updates.
- Network configuration must be documented and validated before automation testing.

#### Implemented Network Configuration

| **Network Component** | **Verified Configuration** |
|---|---|
| Network Mode | Internal Network |
| Internal Network Name | CorpLab |
| Network Adapter | Intel PRO/1000 MT Desktop |
| Network Address | 192.168.50.0/24 |
| Domain Controller IPv4 Address | 192.168.50.10 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | None |
| Preferred DNS Server | 192.168.50.10 |
| IPv4 DHCP | Disabled |
| Promiscuous Mode | Deny |
| Active Directory Domain | corp.example.test |
| NetBIOS Domain Name | CORP |
| External Network Connectivity | Not Configured |

Temporary NAT networking was used during initial virtual machine provisioning.

The virtual machine was subsequently transitioned to the isolated VirtualBox Internal Network named CorpLab before Active Directory deployment.

Static IPv4 addressing, DNS client configuration, DNS hostname resolution, and LDAP service discovery were successfully validated.

The implemented network configuration satisfies the technical network prerequisites for employee lifecycle automation development and testing.

#### Supporting Evidence

- [Isolated Network Configuration](../screenshots/02-desktop-infrastructure/10-desktop-isolated-network-configuration.png)
- [Static IP and DNS Validation](../screenshots/02-desktop-infrastructure/11-desktop-static-ip-and-dns-validation.png)
- [DNS Server Validation](../screenshots/02-desktop-infrastructure/14-desktop-dns-server-validation.png)


### 5.7 Employee Dataset Requirements

Employee lifecycle requests must be supplied through structured CSV files containing fictional employee information.

#### Onboarding Dataset Requirements

| Field | Required | Purpose |
|---|---|---|
| EmployeeID | Yes | Unique employee identification |
| FirstName | Yes | Employee first name |
| LastName | Yes | Employee last name |
| Username | Yes | Active Directory account identification |
| Department | Yes | Departmental organizational unit assignment |
| JobTitle | Yes | Employee position |

#### Offboarding Dataset Requirements

| Field | Required | Purpose |
|---|---|---|
| EmployeeID | Yes | Employee identity verification |
| Username | Yes | Active Directory account lookup |
| Reason | Yes | Account deactivation documentation |

#### Dataset Validation Requirements

- Standard employee identifiers must be unique.
- Standard employee usernames must be unique.
- Required employee attributes must be populated.
- Department values must correspond to existing organizational units.
- Offboarding requests must match the corresponding employee identifiers and usernames.
- Passwords and credentials must not be stored in CSV files.
- Manual and automated benchmark datasets must contain equivalent account configuration requirements.
- Intentionally invalid records must be maintained separately from standard benchmark datasets.

#### Implemented Dataset Configuration

| Component | Validated Configuration |
|---|---|
| Total CSV datasets | 6 |
| Standard onboarding records | 18 |
| Standard offboarding records | 18 |
| Error-handling test records | 10 |
| Total request records | 46 |
| Supported departments | IT, HR, Sales |
| Employee records per benchmark | 9 |
| Employee records per department per benchmark | 3 |
| Dataset validation tool | Windows PowerShell 5.1 |
| Standard dataset integrity | Passed |

Dataset preparation and standard input validation were completed on November 29, 2026.

Successful dataset validation does not establish successful automation execution or Active Directory account management.

Supporting documentation:

- [Employee Test Datasets](../data/README.md)
- [Dataset Inventory Evidence](../screenshots/03-automation-development/01-employee-dataset-inventory.png)
- [Dataset Integrity Validation Evidence](../screenshots/03-automation-development/02-employee-dataset-integrity-validation.png)



#### Manual Benchmark Dataset Revision

On November 29, 2026, a spelling discrepancy was identified for employee EMP014 following the manual onboarding benchmark.

| Attribute | Original Value | Revised Value |
|---|---|---|
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |

Both manual benchmark CSV datasets were updated to match the existing Active Directory account.

The revised employee record was verified for consistency across both affected datasets.

The revision did not change the employee population, employee identifier, departmental distribution, dataset schema, or automated testing datasets.

The original onboarding benchmark time and identified discrepancy were retained for comparative evaluation.

Supporting documentation:

- [Employee Dataset Documentation](../data/README.md)
- [Manual Benchmark Results](../testing/manual-baseline-results.md)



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

The original HP laptop demonstrated limited physical memory availability and performance constraints while operating Windows Server within VirtualBox.

A desktop computer with increased processing, memory, and storage capacity was subsequently selected for continued implementation.

The new desktop provides 16 GB of physical memory, ten processor cores, and a 1 TB NVMe SSD.

Initial hardware assessments identified approximately 8.9 GB of available physical memory before virtual machine provisioning.

The revised virtual machine configuration will initially allocate 6144 MB of memory and four virtual CPUs.

Sustained infrastructure performance remains pending validation.

Historical infrastructure limitations, troubleshooting activities, and corrective actions are retained in the implementation journal.

### Project Budget Classification

The desktop computer was acquired as part of a separately planned personal hardware upgrade rather than a purchase specifically required by the capstone project.

The desktop will be utilized as an available personal computing resource.

Total direct additional project implementation costs remain $0.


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

**Last Updated:** November 29, 2026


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
| BR-06 | Met to Date | Active Directory and PowerShell compatibility testing |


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

| Validation Activity | Status |
|---|---|
| Desktop Hardware Validation | Passed |
| Hardware Virtualization | Passed |
| VirtualBox Installation | Passed |
| Virtual Machine Provisioning | Passed |
| Dynamic Virtual Disk Allocation | Passed |
| Windows Server Installation | Passed |
| Virtual Machine Resource Configuration | Passed |
| Guest Additions Installation | Passed |
| Host-to-Guest Clipboard Functionality | Passed |
| Server Hostname Configuration | Passed |
| Isolated Network Configuration | Passed |
| Static IPv4 Configuration | Passed |
| DNS Client Configuration | Passed |
| Active Directory Domain Services Installation | Passed |
| Domain Controller Promotion | Passed |
| Active Directory Forest and Domain Validation | Passed |
| DNS Server Installation | Passed |
| DNS Hostname Resolution | Passed |
| LDAP Service Discovery | Passed |
| Essential Domain Controller Services | Passed |
| SYSVOL and NETLOGON Shares | Passed |
| Domain Controller Connectivity | Passed |
| Domain Controller Advertising | Passed |
| SysVolCheck Diagnostic | Passed |
| NetLogons Diagnostic | Passed |
| Services Diagnostic | Passed |
| Departmental Organizational Unit Creation | Passed |
| Departmental OU Deletion Protection | Passed |
| Active Directory PowerShell Module | Passed |
| Active Directory Users and Computers | Passed |
| Long-Term Infrastructure Stability | Pending |
| Operating System Update Compliance | Not Evaluated |

All targeted infrastructure functional validation activities have passed.

The infrastructure is ready for employee lifecycle automation development.

Historical HP laptop validation results and infrastructure limitations remain documented in the implementation journal and original infrastructure evidence directory.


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


### 10.8 Development Environment and Dataset Validation Status

| Validation Item | Status |
|---|---|
| Visual Studio Code installation | Passed |
| Microsoft PowerShell extension installation | Passed |
| Windows PowerShell 5.1 availability | Passed |
| Git installation | Passed |
| Git identity configuration | Passed |
| GitHub authentication | Passed |
| GitHub repository cloning | Passed |
| Local repository synchronization at time of cloning | Passed |
| Local repository directory structure | Passed |
| GitHub push functionality | Passed |
| Employee dataset creation | Passed |
| CSV import validation | Passed |
| Employee identifier uniqueness | Passed |
| Employee username uniqueness | Passed |
| Departmental distribution validation | Passed |
| Required employee attribute validation | Passed |
| Automated offboarding record matching | Passed |
| Manual offboarding record matching | Passed |
| Error-handling dataset preparation | Passed |
| Error-handling execution | Pending |
| Manual onboarding benchmark | Passed |
| Manual offboarding benchmark | Passed |
| Automated onboarding execution | Pending |
| Automated offboarding execution | Pending |
| PowerShell script compatibility testing | Pending |
| Performance improvement validation | Pending |

**Validation Date:** November 29, 2026

Development environment configuration and standard employee dataset validation have been completed successfully.

The functional behavior, accuracy, reliability, and performance of the automation solution remain subject to subsequent implementation and testing.

Supporting evidence:

- [Automation Development Evidence](../screenshots/03-automation-development/README.md)
- [Employee Dataset Documentation](../data/README.md)
- [Implementation Journal](implementation-journal.md)


### 10.9 Manual Benchmark Validation Status

**Validation Date:** November 29, 2026

The manual employee lifecycle benchmarks were completed to establish measurable performance and accuracy baselines for evaluating the PowerShell automation solution.

#### Manual Benchmark Validation

| Validation Activity | Expected Result | Actual Result | Status |
|---|---|---|---|
| Manual Onboarding Dataset | 9 employee records | 9 employee records | Passed |
| Manual Employee Account Creation | 9 accounts created | 9 accounts created | Passed |
| IT Employee Account Creation | 3 accounts | 3 accounts | Passed |
| HR Employee Account Creation | 3 accounts | 3 accounts | Passed |
| Sales Employee Account Creation | 3 accounts | 3 accounts | Passed |
| Original Onboarding Record Accuracy | 100% | 88.89% | Failed |
| Post-Benchmark EMP014 Dataset Revision | Consistent employee records | Revised records match | Passed |
| Pre-Offboarding Account Status | 9 enabled accounts | 9 enabled accounts | Passed |
| Manual Employee Account Disabling | 9 disabled accounts | 9 disabled accounts | Passed |
| Employee Account Retention | 9 retained accounts | 9 retained accounts | Passed |
| Manual Offboarding Success Rate | 100% | 100% | Passed |
| Manual Onboarding Time Measurement | Recorded processing time | 1,148 seconds | Passed |
| Manual Offboarding Time Measurement | Recorded processing time | 258 seconds | Passed |
| Manual Benchmark Evidence Inventory | 10 screenshots | 10 screenshots | Passed |
| Combined Manual Performance Baseline | Established baseline | 1,406 seconds | Passed |

The original onboarding record accuracy reflects the one identified discrepancy among nine employee records based on the reported verification results.

The post-benchmark dataset revision does not retroactively change the original onboarding accuracy result.

#### Established Performance Baseline

| Performance Metric | Onboarding | Offboarding | Combined |
|---|---:|---:|---:|
| Requested Operations | 9 | 9 | 18 |
| Successful Operations | 9 | 9 | 18 |
| Processing Time (Seconds) | 1,148 | 258 | 1,406 |
| Processing Time (MM:SS) | 19:08 | 04:18 | 23:26 |
| Average Time per Operation (Seconds) | 127.56 | 28.67 | 78.11 |
| Operation Success Rate | 100% | 100% | 100% |
| Identified Discrepancies | 1 | 0 | 1 |

#### Automation Performance Evaluation Targets

| Evaluation Criterion | Required Result | Actual Result | Status |
|---|---|---|---|
| Automated Onboarding Processing Time | 574 seconds or less | Not measured | Pending |
| Automated Offboarding Processing Time | 129 seconds or less | Not measured | Pending |
| Combined Automated Processing Time | 703 seconds or less | Not measured | Pending |
| Processing Time Reduction | At least 50% | Not measured | Pending |
| Automated Onboarding Record Accuracy | 100% | Not measured | Pending |
| Automated Offboarding Accuracy | 100% | Not measured | Pending |
| Automated Organizational Unit Placement | 100% | Not measured | Pending |
| Automated Account Retention | 100% | Not measured | Pending |
| Automated Error-Handling Validation | Expected behavior achieved | Not tested | Pending |

The manual benchmark results establish the baseline for subsequent comparative performance evaluation.

The completion of manual benchmarking does not establish satisfaction of the automated functional requirements, nonfunctional performance requirements, or final project acceptance criteria.

#### Supporting Evidence

- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Manual Benchmark Evidence Index](../screenshots/04-manual-baseline/README.md)
- [Employee Dataset Documentation](../data/README.md)
- [Implementation Journal](implementation-journal.md)



## 11. Configuration Change History

| Change ID | Date | Component | Original Configuration | Revised Configuration | Justification |
|---|---|---|---|---|---|
| CHG-01 | November 25, 2026 | Virtualization Host | Apple MacBook Pro | HP laptop | Eliminate x64 processor emulation requirements. |
| CHG-02 | November 26, 2026 | Virtual Machine Memory | 4096 MB | 3072 MB | Reduce host memory pressure. |
| CHG-03 | November 26, 2026 | Host Operating System Upgrade | Available Windows 11 feature upgrade | Retain Windows 11 Home 25H2 | Maintain a consistent implementation and testing environment. |
| CHG-04 | November 26, 2026 | Host Startup Applications | Nonessential startup applications enabled | Selected nonessential startup applications disabled | Improve physical memory availability for virtualization. |
| CHG-05 | November 27, 2026 | Host AC Power Mode | Best Power Efficiency | Balanced | Support consistent host performance during virtualization. |
| CHG-06 | November 27, 2026 | Host AC Sleep Timeout | 10 minutes | Never | Reduce the risk of inactivity-related virtual machine interruptions. |
| CHG-07 | November 28, 2026 | Virtualization Host | HP laptop with Intel Core i3-1125G4 and 8 GB RAM | Desktop workstation with Intel Core Ultra 5 225F and 16 GB RAM | Utilize a separately planned personal hardware upgrade to improve available processing, memory, and storage resources. |
| CHG-08 | November 28, 2026 | Virtual Machine Memory | 3072 MB | 6144 MB | Increase guest memory allocation using the additional physical memory available on the desktop host. |
| CHG-09 | November 28, 2026 | Virtual Machine Processor Allocation | 2 virtual CPUs | 4 virtual CPUs | Increase processing capacity available to Windows Server and Active Directory services. |
| CHG-10 | November 28, 2026 | Virtual Machine Storage Capacity | 80 GB dynamic VDI | 100 GB dynamic VDI | Provide additional storage capacity for server services, automation development, and testing. |

All revised desktop virtual machine resource allocations were successfully implemented and validated on November 28, 2026.

The desktop workstation was acquired as part of a separately planned personal hardware upgrade and was not purchased specifically for the capstone project.

Total direct additional project implementation cost remains $0.

These configuration changes do not modify the project's business requirements, functional requirements, nonfunctional requirements, acceptance criteria, or functional scope.

Historical configuration changes are retained to provide traceability throughout the project implementation lifecycle.

Additional implementation details and supporting evidence are available in the following documents:

- [Implementation Journal](implementation-journal.md)
- [Original Infrastructure Evidence](../screenshots/01-infrastructure-setup/README.md)
- [Desktop Infrastructure Evidence](../screenshots/02-desktop-infrastructure/README.md)

Detailed configuration decisions, troubleshooting activities, and validation results are maintained in the [Implementation Journal](implementation-journal.md).

Any future changes to the requirements, technical environment, or project scope will be documented in the implementation journal and reflected in this document as appropriate.

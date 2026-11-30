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

Desktop virtualization functionality has been demonstrated through DC01 deployment and automation testing. Sustained workload performance and long-term stability remain pending validation.


### 5.2 Virtualization Platform

| **Component** | **Configuration** |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Version | 7.2.22 |
| Revision | r175245 |
| Host Operating System | Windows 11 Home |
| Hardware Virtualization | Enabled |
| Installation Status | Completed |
| Command-Line Administration | Verified |
| Licensing Cost | $0 |

Oracle VirtualBox remains the selected virtualization platform.

The previous installation was successfully validated on the HP laptop. The desktop installation has also been completed and functionally validated.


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

CSV-driven onboarding, account creation, departmental placement, and independent configuration verification have been demonstrated for the standard nine-employee cohort following recovery. Standard automated offboarding has also passed independent verification. Mixed-record and additional safety testing subsequently passed; see section 10.13.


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

The implemented virtual machine configuration allocates 6144 MB of memory and four virtual CPUs.

Sustained infrastructure performance remains pending validation.

Historical infrastructure limitations, troubleshooting activities, and corrective actions are retained in the implementation journal.

### Project Budget Classification

The desktop computer was acquired as part of a separately planned personal hardware upgrade rather than a purchase specifically required by the capstone project.

The desktop is utilized as an available personal computing resource.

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

Offboarding validation will verify:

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
| Passed with limitation | Demonstrated functionality meets the tested requirement; a specific untested boundary remains. |
| Partially verified | Evidence supports part of the requirement but does not establish the full target. |
| Review pending | Final documentation or repository review remains outstanding. |
| Not Evaluated | Activity was not assessed within the completed testing. |


### 10.2 Business Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| BR-01 | Passed | Measured onboarding execution reduction 95.28% including recovery; end-to-end reduction not established |
| BR-02 | Passed | Measured offboarding execution reduction 99.48%; timing boundaries differ |
| BR-03 | Passed | Final 10/10 onboarding and 10/10 offboarding; 260/260 independent checks; initial discrepancy retained |
| BR-04 | Passed | 10 automated accounts independently verified disabled; existing session termination not evaluated |
| BR-05 | Passed | $0 direct additional project expenditure; personal desktop upgrade excluded |
| BR-06 | Passed | Windows Server 2022 AD DS and Windows PowerShell 5.1 functional validation |


### 10.3 Functional Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| FR-01 | Passed | Standard and mixed-record CSV imports demonstrated |
| FR-02 | Passed | 10 valid accounts created and independently verified following recovery |
| FR-03 | Passed | 10/10 valid accounts assigned to correct departmental OUs |
| FR-04 | Passed | Username lookup, duplicate detection and identity mismatch rejection demonstrated |
| FR-05 | Passed | 10 valid automated accounts independently verified disabled |
| FR-06 | Passed | Structured success and outcome reporting demonstrated |
| FR-07 | Passed with limitation | Invalid requests rejected with explanatory messages; runtime exception handler implemented but not deliberately triggered |
| FR-08 | Passed | 110/110 onboarding and 150/150 offboarding independent checks |


### 10.4 Nonfunctional Requirements Status

| ID | Status | Validation Method |
|---|---|---|
| NFR-01 | Partially verified | 96.05% measured execution reduction; equivalent end-to-end reduction not established |
| NFR-02 | Passed | Final 10/10 valid onboarding records; initial standard independent result 8/9 retained |
| NFR-03 | Passed | 10/10 valid offboarding requests independently verified |
| NFR-04 | Review pending | Secure password prompts, fictional CSVs and local log exclusions implemented; final repository exposure review pending |
| NFR-05 | Passed | Documented automation and independent verification scripts implemented and functionally validated |
| NFR-06 | Review pending | Execution and results demonstrated; final root README review pending |
| NFR-07 | Passed | $0 direct additional implementation cost |
| NFR-08 | Passed with limitation | Environment and procedures documented; independent rebuild not performed |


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

The infrastructure has supported standard onboarding, recovery, and offboarding testing. Targeted diagnostics passed after the interruption; the cause of the missing account and long-term stability remain unresolved.

Historical HP laptop validation results and infrastructure limitations remain documented in the implementation journal and original infrastructure evidence directory.


### 10.6 Deliverable Status

| ID | Status |
|---|---|
| D-01 | Passed |
| D-02 | Passed |
| D-03 | Passed |
| D-04 | Passed |
| D-05 | Passed |
| D-06 | Passed |
| D-07 | Passed |
| D-08 | Review pending |
| D-09 | Passed |
| D-10 | Passed |


### 10.7 Acceptance Criteria Status

| ID | Target | Actual Result | Status |
|---|---|---|---|
| AC-01 | At least 50% | Onboarding 95.28% including recovery; offboarding 99.48%; combined 96.05%; timing boundaries differ | Partially verified |
| AC-02 | 100% | Final 10/10 valid accounts correctly created and placed; initial independent 8/9 retained | Passed |
| AC-03 | 100% | 10/10 valid accounts independently verified disabled | Passed |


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
| Error-handling execution | Passed |
| Manual onboarding benchmark | Passed |
| Manual offboarding benchmark | Passed |
| Automated onboarding execution | Passed |
| Automated offboarding execution | Passed |
| PowerShell script compatibility testing | Passed |
| Performance improvement validation | Partially verified |

**Validation Date:** November 29, 2026

Development environment configuration and standard employee dataset validation have been completed successfully.

Standard onboarding and offboarding functionality and Windows PowerShell 5.1 compatibility have been demonstrated. Mixed-record reliability and error handling passed; the final performance evaluation retains the timing-boundary limitation.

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
| Automated Onboarding Processing Time | 574 seconds or less | 38.62 seconds initial; 54.18 seconds combined execution | Passed |
| Automated Offboarding Processing Time | 129 seconds or less | 1.33 seconds | Passed |
| Combined Automated Processing Time | 703 seconds or less | 55.51 seconds | Passed |
| Processing Time Reduction | At least 50% | Onboarding 95.28%; offboarding 99.48%; combined 96.05% (execution comparison) | Partially verified |
| Automated Onboarding Record Accuracy | 100% | Final 10/10 following recovery and mixed-record testing | Passed |
| Automated Offboarding Accuracy | 100% | Final 10/10 | Passed |
| Automated Organizational Unit Placement | 100% | Final 10/10 correct | Passed |
| Automated Account Retention | 100% | Final 10/10 retained | Passed |
| Automated Error-Handling Validation | Expected behavior achieved | 23/23 expected outcomes | Passed |

The manual benchmark results establish the baseline for subsequent comparative performance evaluation.

The completion of manual benchmarking does not establish satisfaction of the automated functional requirements, nonfunctional performance requirements, or final project acceptance criteria.

#### Supporting Evidence

- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Manual Benchmark Evidence Index](../screenshots/04-manual-baseline/README.md)
- [Employee Dataset Documentation](../data/README.md)
- [Implementation Journal](implementation-journal.md)



### 10.10 Automated Onboarding Validation Status

**Validation Date:** November 29, 2026

| Validation Activity | Actual Result | Status |
|---|---|---|
| Source and deployed onboarding script syntax | Zero errors | Passed |
| Normalized onboarding script SHA-256 comparison | Source and deployed content matched | Passed |
| Initial WhatIf safety test | 9 previewed; 0 created; 0.94 seconds | Passed |
| Initial batch completion reporting | Summary property missing | Failed |
| Corrected WhatIf retest | 9 previewed; 0 created; batch completion N/A; 0.95 seconds | Passed |
| Initial live onboarding execution | 9 reported successful; 99 of 99 internal checks; 38.62 seconds | Passed |
| Initial independent verification | 8 of 9 accounts; 88 of 99 checks; 88.89% | Failed |
| Targeted domain controller diagnostics | All five reported tests passed | Passed |
| Recovery preview | 8 skipped; 1 previewed; 0 attempted; 1.37 seconds | Passed |
| Live recovery | 8 skipped; 1 created; 11 of 11 checks; 15.56 seconds | Passed |
| Final independent verification | 9 of 9 accounts; 99 of 99 checks; 100% | Passed |
| Reusable verification script syntax | Zero errors | Passed |
| Reusable verification script execution | 9 of 9; 99 of 99; zero missing, failed, or query errors | Passed |
| Explicit Confirm parameter behavior | Declined operation preserved state | Passed |
| Mixed-record onboarding error handling | 5/5 expected outcomes in each preview and live run | Passed |
| Automated offboarding | Standard cohort passed; see section 10.11 | Passed |

#### Onboarding Performance Evaluation

| Metric | Result |
|---|---:|
| Manual onboarding baseline | 1,148.00 seconds |
| Maximum automated onboarding target | 574.00 seconds |
| Initial automated execution | 38.62 seconds |
| Initial execution time reduction | 96.64% |
| Live recovery execution | 15.56 seconds |
| Combined automation execution | 54.18 seconds |
| Combined execution time saved | 1,093.82 seconds |
| Combined execution time reduction | 95.28% |
| Final standard-cohort employee accuracy | 100% |
| Final standard-cohort attribute accuracy | 100% |

The initial script reported nine successful account creations, but subsequent independent verification found EMP009 missing following a virtual machine restart. The cause was not conclusively established. Recovery created the missing account and skipped eight existing accounts. Both final independent verification and subsequent reusable verification confirmed all 99 configuration checks.

Combined execution timing excludes the interruption, restart, troubleshooting, diagnostics, recovery preview, and independent verification. It is not an end-to-end recovery measurement. The measured onboarding execution target has been met, and the consolidated execution comparison is recorded in section 10.12. The final performance evaluation is partially verified because timing boundaries differ.

The reusable verification script was functionally validated but not independently hash-verified against its source. Mixed-record and confirmation testing subsequently passed; deliberate runtime exception injection was not performed. Password-change configuration was verified through directory attributes, not interactive authentication. Long-term persistence remains unverified.

The nine standard employee accounts were subsequently disabled and independently verified during automated offboarding. The additional valid mixed-record onboarding request subsequently passed all 11 independent checks; NFR-02 and AC-02 are satisfied in the final verified state.

#### Supporting Evidence

- [Onboarding Automation Script](../scripts/Invoke-EmployeeOnboarding.ps1)
- [Reusable Onboarding Verification Script](../testing/Test-EmployeeOnboarding.ps1)
- [Automated Onboarding Test Results](../testing/automated-onboarding-results.md)
- [Automation Development Evidence](../screenshots/03-automation-development/README.md)
- [Implementation Journal](implementation-journal.md)


### 10.11 Automated Offboarding Validation Status

**Validation Date:** November 29, 2026

| Validation Activity | Actual Result | Status |
|---|---|---|
| Source and deployed offboarding script syntax | Zero errors | Passed |
| Normalized script and CSV SHA-256 comparison | Source and deployed content matched | Passed |
| Pre-deactivation account validation | 9 present; 9 enabled | Passed |
| Persistent configuration snapshot | 9 enabled accounts; 49,808 bytes | Passed |
| WhatIf safety test | 9 previewed; 0 attempted; 1.42 seconds | Passed |
| Independent WhatIf verification | 9 enabled; 0 disabled | Passed |
| Live offboarding execution | 9 successful; 135 of 135 internal checks; 1.33 seconds | Passed |
| Independent account verification | 9 retained; 9 disabled | Passed |
| Independent configuration verification | 135 of 135 checks; 100% | Passed |
| Reusable verification script host syntax | Zero errors | Passed |
| Reusable verification script normalized hash comparison | Matching hashes reported | Passed |
| Reusable verification script execution | 9 of 9; 135 of 135; 100%; overall Passed | Passed |
| Mixed-record offboarding error handling | 5/5 expected outcomes in each preview and live run | Passed |
| Already-disabled account handling | Correctly skipped | Passed |
| Unauthorized OU rejection | Rejected; account remained enabled and in original OU | Passed |
| Explicit Confirm and declined operation behavior | Declined; account remained enabled | Passed |

#### Offboarding Performance Evaluation

| Metric | Result |
|---|---:|
| Manual offboarding baseline | 258.00 seconds |
| Maximum automated offboarding target | 129.00 seconds |
| Automated execution | 1.33 seconds |
| Execution time saved | 256.67 seconds |
| Execution time reduction | 99.48% |
| Standard employee accuracy | 100% |
| Standard configuration accuracy | 100% |

All nine standard accounts remain present and disabled. Independent verification confirmed the intended status change and preservation of fourteen selected configuration properties per account. No corrective live offboarding execution was required.

The pre-offboarding XML snapshot is retained locally and excluded from the repository. The reusable verifier's exact normalized hash and separate server-side parser output were not retained in the recorded results. WhatIf verification confirmed account status, not every configuration property.

Configuration checks do not establish preservation of every directory attribute, effective group membership, password contents, or immediate termination of existing authenticated sessions. Authorized OU checks are application-level safeguards, not directory permission boundaries. Mixed-record, unauthorized OU and declined confirmation testing subsequently passed. The valid mixed-record request passed all 15 independent checks; NFR-03 and AC-03 are satisfied.

#### Supporting Evidence

- [Offboarding Automation Script](../scripts/Invoke-EmployeeOffboarding.ps1)
- [Reusable Offboarding Verification Script](../testing/Test-EmployeeOffboarding.ps1)
- [Automated Offboarding Test Results](../testing/automated-offboarding-results.md)
- [Automation Development Evidence](../screenshots/03-automation-development/README.md)
- [Implementation Journal](implementation-journal.md)

### 10.12 Consolidated Lifecycle Evaluation

| Operation | Manual Time (Seconds) | Automated Execution (Seconds) | Reduction |
|---|---:|---:|---:|
| Onboarding | 1148.00 | 54.18 | 95.28% |
| Offboarding | 258.00 | 1.33 | 99.48% |
| Combined | 1406.00 | 55.51 | 96.05% |

Measured execution time saved: 1,350.49 seconds. The combined execution target of 703 seconds or less was met.

| Accuracy Measurement | Manual | Final Automated |
|---|---:|---:|
| Onboarding employee record accuracy | 88.89% | 100% |
| Offboarding employee accuracy | 100% | 100% |

Final independent verification passed 99 onboarding checks and 135 offboarding checks, totaling 234 of 234 checks across 18 account-operation verifications involving nine unique automated employee accounts. The original onboarding discrepancy and recovery remain separately documented.

The manual benchmark includes final verification, whereas automated execution includes internal verification but excludes separate independent verification. Onboarding execution includes the live recovery but excludes interruption, troubleshooting, diagnostics, and recovery preview time. The measured execution comparison exceeds the 50% target, but does not establish an equivalent end-to-end reduction. NFR-01 and AC-01 are classified as partially verified; the measured execution target was exceeded, but equivalent end-to-end improvement was not established.

Standard and mixed-record valid-record functionality and planned safety tests have passed. Final documentation and repository review remain outstanding. Direct additional project cost is $0.

---

### 10.13 Final Error-Handling and Safety Validation

**Validation Date:** November 29, 2026

| Activity | Result | Status |
|---|---|---|
| Mixed onboarding preview | 3 rejected, 1 skipped, 1 previewed; no account changes observed | Passed |
| Mixed onboarding live | 3 rejected, 1 skipped, 1 created; 11/11 independent checks | Passed |
| Mixed offboarding preview | 3 rejected, 1 skipped, 1 previewed; expected enabled states preserved | Passed |
| Mixed offboarding live | 3 rejected, 1 skipped, 1 disabled; 15/15 independent checks | Passed |
| Unauthorized OU safeguard | 1 rejected; enabled state and original OU preserved | Passed |
| Offboarding confirmation | 1 declined; account remained enabled | Passed |
| Onboarding confirmation | 1 declined; no new account identified | Passed |
| Temporary object cleanup | Temporary account and SafetyTesting OU removed | Passed |
| Final environment | 19 expected accounts present and disabled; ADWS, DNS and NTDS running; both snapshots retained | Passed |

All 23 request outcomes matched expectations across the seven executions. All 20 internal error-handling and safety acceptance criteria passed. These are internal test criteria, not additional capstone rubric requirements. The tests did not deliberately trigger a runtime exception or establish concurrent-operation safety.

- [Error-Handling and Safety Results](../testing/error-handling-results.md)
- [Automation Evidence Index](../screenshots/03-automation-development/README.md)
- [Final Environment Validation](../screenshots/03-automation-development/43-final-lab-environment-validation.png)

### 10.14 Final Project Evaluation

| Metric | Final result |
|---|---:|
| Valid automated onboarding records | 10/10 |
| Valid automated offboarding requests | 10/10 |
| Independent onboarding checks | 110/110 |
| Independent offboarding checks | 150/150 |
| Combined independent checks | 260/260 |
| Expected safety request outcomes | 23/23 |
| Manual benchmark time | 1,406.00 seconds |
| Automated benchmark execution time including live recovery | 55.51 seconds |
| Measured execution reduction | 96.05% |
| Direct additional project expenditure | $0 |
| Total screenshot evidence | 101 |

The combined accuracy covers 20 account-operation verifications involving 10 unique automated employees. The initial independent onboarding result was 8/9; recovery and final verification are reported separately. The mixed-record and safety executions are excluded from the performance benchmark.

The solution satisfies the tested functional objectives and final valid-record accuracy targets. The measured execution improvement exceeds 50%, but NFR-01 and AC-01 remain partially verified because manual timing includes final verification while automated timing excludes independent verification and recovery-related overhead. No equivalent end-to-end reduction is claimed. Long-term stability, production-scale performance, session termination, and deliberately induced runtime exceptions were not established.

Technical implementation and planned functional testing are complete. The final technical evaluation is documented here (D-10); academic Task 3 reporting is separate. Final root README review, diagram inventory confirmation, repository credential exposure review and GitHub publication remain outstanding. No additional technical scenarios are required for the planned scope.

---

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
| CHG-11 | November 29, 2026 | Onboarding execution summary | BatchCompletionPercent omitted from summary object | BatchCompletionPercent included | Correct reporting discrepancy identified during WhatIf testing; retest passed. |

| CHG-12 | November 29, 2026 | Offboarding validation safeguards | Initial script design | Authorized direct OU checks, exact identity comparisons, pre-modification revalidation, explicit WhatIf propagation | Strengthen account targeting and preview safeguards before deployment; subsequent mixed-record and safety tests passed. |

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
# Active Directory Lifecycle Automation

PowerShell-based identity lifecycle automation for employee onboarding and offboarding in a simulated enterprise Windows Server environment.

![Project Status](https://img.shields.io/badge/Status-In%20Development-yellow)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-blue)
![Windows Server](https://img.shields.io/badge/Windows%20Server-2022-blue)
![Active Directory](https://img.shields.io/badge/Active%20Directory-AD%20DS-blue)
![VirtualBox](https://img.shields.io/badge/VirtualBox-7.2.22-blue)
![Git](https://img.shields.io/badge/Git-2.56.1-orange)
![VS Code](https://img.shields.io/badge/Editor-VS%20Code-blue)

**Project Status:** In Development

**Current Phase:** Employee Lifecycle Automation Development

**Infrastructure Deployment:** Complete

**Infrastructure Functional Validation:** Passed

**Development Environment:** Complete

**Standard Employee Dataset Validation:** Passed

**Last Updated:** November 29, 2026

---

## Project Highlights

- Enterprise Active Directory infrastructure deployment and administration.
- Windows Server 2022 provisioning and virtualization.
- PowerShell-based server configuration and administration.
- Isolated enterprise lab network implementation.
- Active Directory forest and domain controller deployment.
- DNS administration and service discovery validation.
- Departmental organizational unit implementation.
- Domain controller health assessment and diagnostic testing.
- Infrastructure resource planning and hardware transition management.
- Local PowerShell development environment and Git repository configuration.
- Six fictional CSV datasets and PowerShell-based data integrity validation.
- Comparable manual and automated benchmark datasets.
- CSV-driven employee account provisioning and deactivation (Planned).
- Automated account management validation and error handling (Planned).
- Manual versus automated workflow performance analysis (Planned).

---

## Project Overview

This project focuses on automating employee onboarding and offboarding within a simulated enterprise Windows environment using PowerShell and Active Directory Domain Services (AD DS).

The solution is designed to reduce repetitive administrative tasks, improve account management consistency, and strengthen identity lifecycle management through standardized automation.

The project encompasses infrastructure provisioning, Windows Server administration, Active Directory configuration, PowerShell automation, performance testing, troubleshooting, and technical documentation.

The underlying Active Directory infrastructure has been successfully deployed and functionally validated. The development environment and employee datasets are complete. Manual benchmarking, script development, and performance evaluation represent the next implementation milestones.

---

## Business Problem

Manual employee account management can introduce administrative delays, inconsistent account configuration, and security risks associated with accounts that remain active after employee separation.

This project simulates a small business with approximately 50 employees across three departments:

- Information Technology (IT)
- Human Resources (HR)
- Sales

The proposed solution uses CSV-driven PowerShell automation to standardize employee account creation, departmental organizational unit placement, and account deactivation.

---

## Project Objectives

- Automate employee account creation.
- Automate departmental organizational unit placement.
- Automate employee account deactivation.
- Implement error handling and execution confirmation.
- Reduce repetitive administrative workload.
- Compare manual and automated processing times.
- Validate account management accuracy.
- Maintain a zero-dollar additional implementation budget.

---

## System Architecture

The project uses an isolated virtualized Windows Server environment to simulate enterprise identity lifecycle management.

The physical host, virtual machine, internal network, Active Directory forest, DNS services, and departmental organizational units have been implemented and validated.

```mermaid
flowchart TD
    A["Desktop Physical Host<br/>Windows 11 Home<br/>16 GB DDR5"]
    B["Oracle VirtualBox 7.2.22"]
    N["CorpLab Internal Network<br/>192.168.50.0/24"]
    C["DC01 Virtual Machine<br/>Windows Server 2022<br/>192.168.50.10"]
    D["Active Directory Domain Services<br/>corp.example.test"]
    E["Active Directory-Integrated DNS"]
    F["PowerShell Automation<br/>Planned"]
    G["Employee CSV Data<br/>Prepared and Validated"]
    H["IT Organizational Unit"]
    I["HR Organizational Unit"]
    J["Sales Organizational Unit"]
    K["Operation Results and Validation<br/>Planned"]

    A --> B
    B --> C
    B --> N
    N --- C
    C --> D
    C --> E
    C -.-> F
    G -.-> F
    F -.-> D
    D --> H
    D --> I
    D --> J
    F -.-> K

    classDef implemented fill:#dcfce7,stroke:#15803d,color:#14532d
    classDef planned fill:#fef3c7,stroke:#d97706,color:#78350f,stroke-dasharray:5 5

    class A,B,N,C,D,E,H,I,J,G implemented
    class F,K planned
```

**Diagram Legend**

- Green: Implemented and validated infrastructure or prepared standard input data.
- Yellow: Planned automation components.

The architecture diagram represents the intended complete solution. Infrastructure components are operational, while employee lifecycle automation components remain under development.

---

## Planned Automation Workflow

```mermaid
flowchart TD
    A["Import Employee CSV"]
    B["Validate Employee Information"]
    C{"Lifecycle Operation"}
    D["Create Employee Account"]
    E["Assign Departmental OU"]
    F["Locate Existing Account"]
    G["Disable Employee Account"]
    H["Verify Account Configuration"]
    I["Report Operation Results"]
    J["Report Validation Error"]

    A --> B
    B -->|Valid| C
    B -->|Invalid| J
    C -->|Onboarding| D
    D --> E
    E --> H
    C -->|Offboarding| F
    F --> G
    G --> H
    H --> I
```

The automation workflow represents the planned employee onboarding and offboarding processes.

Final workflow documentation will reflect the completed scripts and validated execution results.

---

## Lab Environment

### Physical Host

| Component | Specification |
|---|---|
| System | Desktop Workstation |
| System Model | GamingPC |
| Processor | Intel Core Ultra 5 225F |
| Architecture | x64 |
| Physical Cores | 10 |
| Logical Processors | 10 |
| Base Clock Speed | 3.30 GHz |
| Memory | 16 GB DDR5 |
| Memory Speed | 5600 MT/s |
| Memory Slots Used | 1 of 4 |
| Storage | 1 TB NVMe SSD |
| Storage Model | ADATA LEGEND 860 |
| Operating System | Windows 11 Home |
| Hardware Virtualization | Enabled |

### Virtual Environment

| Component | Configuration |
|---|---|
| Hypervisor | Oracle VirtualBox |
| VirtualBox Version | 7.2.22 |
| VirtualBox Revision | r175245 |
| Virtual Machine | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| OS Build | 20348 |
| Architecture | x64 |
| Virtual CPUs | 4 |
| Virtual Memory | 6144 MB |
| Virtual Disk | 100 GB Dynamic VDI |
| Storage Controller | SATA |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| EFI | Disabled |
| Guest Additions | Installed |
| Clipboard Sharing | Host to Guest |
| Shared Folders | None |

### Network Configuration

| Component | Configuration |
|---|---|
| Network Mode | Internal Network |
| Network Name | CorpLab |
| Network Adapter | Intel PRO/1000 MT Desktop |
| Network Address | 192.168.50.0/24 |
| Static IPv4 Address | 192.168.50.10 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | None |
| Preferred DNS | 192.168.50.10 |
| IPv4 DHCP | Disabled |
| Promiscuous Mode | Deny |
| External Network Connectivity | Not Configured |

### Active Directory Environment

| Component | Configuration |
|---|---|
| Forest Root Domain | corp.example.test |
| NetBIOS Domain Name | CORP |
| Domain Controller | DC01 |
| Fully Qualified Domain Name | DC01.corp.example.test |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Global Catalog | Enabled |
| Writable Domain Controller | Yes |
| DNS Server | Installed and Running |
| DNS Integration | Active Directory Integrated |
| Active Directory PowerShell Module | Operational |
| Active Directory Users and Computers | Operational |

### Organizational Unit Structure

```text
corp.example.test
├── IT
├── HR
└── Sales
```

| Department | Distinguished Name |
|---|---|
| Information Technology | OU=IT,DC=corp,DC=example,DC=test |
| Human Resources | OU=HR,DC=corp,DC=example,DC=test |
| Sales | OU=Sales,DC=corp,DC=example,DC=test |

All three departmental organizational units are protected from accidental deletion.

[View Active Directory Organizational Structure](screenshots/02-desktop-infrastructure/17-desktop-active-directory-ou-structure.png)

### Infrastructure Transition

The project transitioned from an HP laptop to a desktop workstation acquired through a separately planned personal hardware upgrade.

The revised infrastructure configuration provides increased processing, memory, and storage capacity for continued project implementation.

Desktop virtual machine deployment, isolated networking, Active Directory configuration, DNS functionality, and targeted infrastructure diagnostics have been successfully validated.

Direct additional project implementation costs remain $0.

---

## Technologies

| Technology | Application |
|---|---|
| Windows Server 2022 | Server operating system |
| Oracle VirtualBox | Infrastructure virtualization |
| VBoxManage | Command-line virtualization administration |
| Windows PowerShell | System administration and automation |
| Active Directory Domain Services | Centralized identity management |
| Active Directory PowerShell Module | Programmatic directory administration |
| Active Directory Users and Computers | Graphical directory administration |
| DNS | Active Directory name resolution and service discovery |
| DCDiag | Domain controller diagnostic testing |
| CSV | Structured employee account information and test datasets |
| Visual Studio Code | PowerShell development and documentation |
| Microsoft PowerShell Extension 2025.4.0 | PowerShell development support |
| Git for Windows 2.56.1.windows.1 | Local version control |
| Git Credential Manager | GitHub authentication |
| Git and GitHub | Version control and technical documentation |
| Windows Task Manager | Resource monitoring and performance assessment |
| Server Manager | Server administration and health monitoring |
| Windows Event Viewer | System event analysis and troubleshooting |

---

## Development Environment

| Component | Configuration |
|---|---|
| Host | Windows 11 Home |
| Editor | Visual Studio Code |
| PowerShell Extension | 2025.4.0 |
| Windows PowerShell | 5.1.26100.9818 (Desktop) |
| Git | 2.56.1.windows.1 |
| Default Branch | main |
| Remote Transport | HTTPS |
| Repository Clone and Initial Synchronization | Passed |
| GitHub Push Validation | Pending |

Windows PowerShell 5.1 is the script compatibility target. Execution compatibility on DC01 remains pending testing.

## Employee Test Datasets

| Dataset | Records | Purpose |
|---|---:|---|
| employees-onboarding.csv | 9 | Automated onboarding |
| employees-offboarding.csv | 9 | Automated offboarding |
| employees-manual-baseline.csv | 9 | Manual onboarding benchmark |
| employees-manual-offboarding.csv | 9 | Manual offboarding benchmark |
| employees-onboarding-errors.csv | 5 | Onboarding error handling |
| employees-offboarding-errors.csv | 5 | Offboarding error handling |
| **Total** | **46** | **Lifecycle test requests** |

### Standard Dataset Validation

| Validation | Actual | Status |
|---|---:|---|
| Standard employee records | 18 | Passed |
| Unique employee IDs | 18 | Passed |
| Unique usernames | 18 | Passed |
| IT employees | 6 | Passed |
| HR employees | 6 | Passed |
| Sales employees | 6 | Passed |
| Standard offboarding requests | 18 | Passed |
| Automated matching records | 9 | Passed |
| Manual matching records | 9 | Passed |
| Invalid departments | 0 | Passed |
| Incomplete employee records | 0 | Passed |

Manual and automated datasets each contain nine employees with equivalent attribute requirements and three employees per department. Distinct identifiers prevent account conflicts. Intentionally invalid records are maintained separately. An initial username mismatch was corrected and the offboarding matching validation passed on retest.

No passwords are stored in the datasets. Dataset validation does not establish account provisioning, deactivation, error-handling functionality, or performance improvement.

[Dataset documentation](data/README.md) | [Dataset inventory evidence](screenshots/03-automation-development/01-employee-dataset-inventory.png) | [Dataset integrity evidence](screenshots/03-automation-development/02-employee-dataset-integrity-validation.png)

---

## Project Methodology

This project follows a simplified Systems Development Life Cycle (SDLC):

1. Planning
2. Analysis
3. Design
4. Development
5. Testing
6. Implementation and Evaluation

Technical decisions, configuration changes, troubleshooting activities, and validation results are recorded throughout implementation.

---

## Implementation Progress

### Planning and Design

- [x] Define the business problem.
- [x] Establish project objectives.
- [x] Define functional and nonfunctional requirements.
- [x] Establish project acceptance criteria.
- [x] Define the proposed system architecture.
- [x] Evaluate hardware and processor compatibility.
- [x] Select virtualization platform.
- [x] Establish GitHub repository and project documentation.

### Original Infrastructure Deployment

- [x] Install Oracle VirtualBox on the HP laptop.
- [x] Obtain Windows Server installation media.
- [x] Provision the initial virtual machine.
- [x] Validate dynamic virtual storage.
- [x] Assess and optimize host memory utilization.
- [x] Adjust virtual hardware configuration.
- [x] Validate virtual machine startup.
- [x] Install Windows Server 2022.
- [x] Configure the built-in Administrator account.
- [x] Validate initial operating system functionality.
- [x] Assess initial server service alerts.
- [x] Investigate unexpected shutdown events.
- [x] Validate operating system configuration using PowerShell.
- [x] Investigate host power management and supported sleep states.
- [x] Optimize host power management configuration.
- [x] Validate revised power settings.
- [x] Conduct controlled virtual machine stability testing.
- [x] Validate unexpected shutdown event status.
- [x] Document initial infrastructure operational acceptance.

### Desktop Infrastructure Deployment

- [x] Assess desktop hardware and virtualization capabilities.
- [x] Update technical requirements and resource allocation.
- [x] Install and validate Oracle VirtualBox.
- [x] Obtain Windows Server installation media.
- [x] Provision DC01 virtual machine.
- [x] Validate dynamic virtual storage.
- [x] Install Windows Server 2022.
- [x] Validate operating system and virtual hardware configuration.
- [x] Install VirtualBox Guest Additions.
- [x] Validate host-to-guest clipboard functionality.
- [x] Configure and validate server hostname.
- [x] Configure isolated CorpLab networking.
- [x] Configure static IPv4 addressing.
- [x] Configure DNS client settings.

### Active Directory Deployment

- [x] Install Active Directory Domain Services.
- [x] Install Active Directory administration tools.
- [x] Deploy Active Directory forest and domain.
- [x] Promote Windows Server to a domain controller.
- [x] Install and configure DNS.
- [x] Validate domain and forest configuration.
- [x] Validate DNS hostname resolution.
- [x] Validate LDAP service discovery.
- [x] Verify essential domain controller services.
- [x] Verify SYSVOL and NETLOGON shares.
- [x] Perform targeted domain controller diagnostics.
- [x] Create departmental organizational units.
- [x] Configure departmental OU deletion protection.
- [x] Validate Active Directory PowerShell administration.
- [x] Validate graphical Active Directory administration.
- [x] Document infrastructure implementation evidence.
- [ ] Assess sustained server performance under automation workloads.

### Automation Development

- [x] Establish the PowerShell development environment.
- [x] Configure Git and clone the GitHub repository.
- [x] Establish local project directory structure.
- [x] Create fictional employee CSV datasets.
- [x] Define employee account configuration standards.
- [x] Validate standard employee dataset integrity.
- [x] Prepare equivalent benchmark datasets and error-handling scenarios.
- [ ] Validate GitHub push functionality.
- [ ] Develop employee onboarding script.
- [ ] Develop employee offboarding script.
- [ ] Implement input validation.
- [ ] Implement error handling.
- [ ] Implement operation confirmation.
- [ ] Implement account management validation.
- [ ] Document script execution procedures.

### Testing and Evaluation

- [ ] Establish manual onboarding performance baseline.
- [ ] Establish manual offboarding performance baseline.
- [ ] Test automated onboarding.
- [ ] Test automated offboarding.
- [ ] Validate account creation accuracy.
- [ ] Validate organizational unit placement.
- [ ] Validate account deactivation accuracy.
- [ ] Perform error handling tests.
- [ ] Document corrective actions and retest results.
- [ ] Compare manual and automated performance.
- [ ] Evaluate project acceptance criteria.
- [ ] Complete final technical documentation.

---

## Infrastructure Validation Results

### Domain Controller Health

Essential domain controller services were verified following Active Directory deployment.

| Service | Status | Startup Type |
|---|---|---|
| Active Directory Domain Services | Running | Automatic |
| DNS Server | Running | Automatic |
| Netlogon | Running | Automatic |
| Kerberos Key Distribution Center | Running | Automatic |
| Active Directory Web Services | Running | Automatic |
| DFS Replication | Running | Automatic |

### Domain Controller Diagnostics

Targeted diagnostic testing was performed using the native Windows Server DCDiag utility.

| Diagnostic Test | Result |
|---|---|
| Connectivity | Passed |
| Advertising | Passed |
| Services | Passed |
| SysVolCheck | Passed |
| NetLogons | Passed |

### Directory and DNS Validation

| Validation Activity | Result |
|---|---|
| Forest and Domain Configuration | Passed |
| Domain Controller Configuration | Passed |
| DNS Server Functionality | Passed |
| DNS Hostname Resolution | Passed |
| LDAP Service Discovery | Passed |
| SYSVOL Share Availability | Passed |
| NETLOGON Share Availability | Passed |
| Departmental OU Creation | Passed |
| Departmental OU Deletion Protection | Passed |
| Active Directory PowerShell Administration | Passed |
| Graphical Active Directory Administration | Passed |

All targeted infrastructure diagnostic tests passed.

These results establish functional readiness for employee lifecycle automation development. They do not represent comprehensive enterprise health testing or long-term performance validation.

[View Domain Controller Diagnostic Evidence](screenshots/02-desktop-infrastructure/15-desktop-domain-controller-health-validation.png)

---

## Technical Challenges and Solutions

### Processor Architecture Compatibility

The original virtualization host was an Apple MacBook Pro with an ARM64 processor.

The intended x64 Windows Server installation would require processor emulation, introducing potential performance limitations and additional configuration complexity.

An existing x64 HP laptop was selected to support native virtualization without additional hardware purchases.

### Host Memory Constraints

Initial HP laptop resource assessments identified elevated physical memory utilization.

Nonessential startup applications were disabled, and host resource availability was reassessed.

Available physical memory increased from approximately 1.7 GB to 3.1 GB following startup optimization.

The virtual machine memory allocation was subsequently reduced from 4096 MB to 3072 MB.

Windows Server installation and initial operation were successfully validated using the revised configuration.

### Server Health Assessment

Initial Server Manager service alerts and critical system events were investigated on the original HP laptop infrastructure.

Two historical Kernel-Power Event ID 41 entries and an Event ID 6008 entry were identified during the investigation.

Service configurations were retained where no immediate corrective action was required.

Graceful operating system shutdown and restart procedures were established to reduce the risk of future unexpected shutdowns.

Historical system events were retained for troubleshooting and documentation purposes.

The cause of the initial unexpected shutdown remains unconfirmed.

Supporting evidence and detailed investigation results are maintained in the implementation journal.

### Host Power Management and Operational Stability

The original HP laptop was configured to enter sleep after 10 minutes of inactivity while connected to AC power.

Windows power settings, supported sleep states, and historical system events were investigated using Windows Settings and PowerShell.

The investigation identified Modern Standby activity within the host operating system.

The following configuration changes were implemented:

| Configuration | Original Setting | Revised Setting |
|---|---|---|
| Plugged-In Power Mode | Best Power Efficiency | Balanced |
| Plugged-In Sleep Timeout | 10 minutes | Never |
| Plugged-In Display Timeout | 10 minutes | 10 minutes |
| Battery Sleep Timeout | 3 minutes | 3 minutes |

The revised configuration was verified using the Windows powercfg command-line utility.

A controlled virtual machine stability assessment was subsequently performed.

| Validation Activity | Result |
|---|---|
| Guest Operating System Accessibility | Passed |
| Guest Boot Time Consistency | Passed |
| New Guest Unexpected Shutdown Events Within Test Window | None detected |
| Host Power Configuration Verification | Passed |
| Initial Infrastructure Operational Acceptance | Passed |

Additional Modern Standby events were identified during subsequent host event log review. However, no corresponding guest interruption was established.

The underlying cause of the original unexpected shutdown remains unconfirmed.

The original infrastructure was accepted for continued implementation before the subsequent desktop transition.

### Desktop Infrastructure Transition

A separately planned personal desktop hardware upgrade provided an opportunity to improve the available virtualization resources.

| Resource | Original HP Laptop | Desktop Workstation |
|---|---|---|
| Processor | Intel Core i3-1125G4 | Intel Core Ultra 5 225F |
| Physical CPU Cores | 4 | 10 |
| Logical Processors | 8 | 10 |
| Physical Memory | 8 GB DDR4 | 16 GB DDR5 |
| Memory Speed | 3200 MT/s | 5600 MT/s |
| Storage Capacity | 256 GB NVMe SSD | 1 TB NVMe SSD |

The increased host resource capacity supported the following virtual machine configuration changes:

| Resource | Previous Allocation | Revised Allocation | Increase |
|---|---|---|---|
| Virtual CPUs | 2 | 4 | 100% |
| Virtual Memory | 3072 MB | 6144 MB | 100% |
| Virtual Disk Capacity | 80 GB | 100 GB | 25% |

A new virtual machine was provisioned on the desktop host using the revised configuration.

Windows Server, isolated networking, Active Directory Domain Services, DNS, and departmental organizational units were successfully deployed and validated.

The infrastructure transition did not modify the project's business requirements, functional requirements, nonfunctional requirements, acceptance criteria, or functional scope.

---

## Infrastructure Performance

### Historical HP Laptop Resource Assessment

| Metric | Before VM Startup | After Windows Server Installation |
|---|---|---|
| CPU Utilization | 1% | 4% |
| Host Memory Utilization | 58% | 87% |
| Available Host Memory | 3.2 GB | 993 MB |
| Disk Utilization | 1% | 0% |

These measurements represent individual observations rather than sustained performance benchmarks.

### Desktop Host Resource Baseline

| Metric | Initial Desktop Assessment |
|---|---|
| Physical Memory | 16 GB |
| Memory In Use | 6.8 GB |
| Available Memory | 8.9 GB |
| Compressed Memory | 27.8 MB |
| Physical Storage Capacity | 1 TB |
| Available Storage | Approximately 937 GB |

The desktop resource baseline was captured before virtual machine deployment.

Increased hardware capacity has been verified. However, comparative workload performance improvements have not yet been formally measured.

Additional resource utilization and performance testing will be conducted during employee lifecycle automation development and evaluation.

---

## Success Criteria

| Metric | Target | Actual Result | Status |
|---|---|---|---|
| Account Management Processing Time Reduction | At least 50% | Not measured | Pending |
| Employee Account Creation Accuracy | 100% | Not measured | Pending |
| Departmental OU Placement Accuracy | 100% | Not measured | Pending |
| Employee Account Deactivation Accuracy | 100% | Not measured | Pending |

Manual and automated processing times will be measured and compared under comparable test conditions.

Initial test results, corrective actions, and retest results will be documented separately.

Infrastructure validation does not constitute successful completion of the employee lifecycle automation acceptance criteria.

---

## Security Considerations

### Implemented Controls

- Isolated VirtualBox internal network.
- No configured default gateway or external network connection.
- Static domain controller IPv4 addressing.
- Active Directory-integrated DNS.
- Departmental organizational unit deletion protection.
- Restricted virtual network promiscuous mode.
- No configured host-to-guest shared folders.
- Graceful server shutdown and restart procedures.

### Project Security Requirements

- Use fictional employee information.
- Keep passwords out of CSV datasets.
- Verify employee identity before offboarding.
- Exclude production systems and organizational data.
- Do not store credentials in the repository.
- Implement controlled employee account creation and deactivation.
- Validate account management operations.
- Restrict unnecessary network exposure.
- Review scripts and documentation for sensitive information.

The isolated lab network configuration has been implemented and validated through configuration inspection.

Employee account management security controls will be further evaluated during automation development and testing.

A final repository security review remains pending.

---

## Technical Competencies

### Demonstrated During Implementation

#### Infrastructure and Systems Administration

- Infrastructure provisioning.
- Virtualization administration.
- Virtual storage management.
- Windows Server installation and configuration.
- Windows PowerShell administration.
- Capacity planning.
- System resource monitoring.
- Virtual network configuration.
- Static IPv4 addressing.
- Configuration management.
- System validation.

#### Active Directory and Identity Administration

- Active Directory Domain Services deployment.
- Active Directory forest and domain configuration.
- Domain controller promotion.
- DNS server administration.
- Active Directory-integrated DNS configuration.
- DNS hostname resolution and service discovery.
- Organizational unit administration.
- Active Directory PowerShell module administration.
- Active Directory Users and Computers administration.
- Domain controller diagnostic testing.
- Foundational identity and access management.

#### Troubleshooting and Operational Support

- Technical troubleshooting.
- Incident investigation.
- Windows Event Log analysis.
- Host power management.
- Operational stability testing.
- Infrastructure configuration verification.
- Risk management.

#### Documentation and Version Control

- Technical documentation.
- Requirements management.
- Implementation evidence collection.
- Configuration change tracking.
- GitHub repository management.
- Version control through GitHub commits.
- Local Git configuration and repository cloning.

#### PowerShell Development and Data Validation

- Visual Studio Code and PowerShell extension configuration.
- CSV import and PowerShell object processing.
- Employee identifier and username uniqueness validation.
- Departmental distribution and required field validation.
- Employee identity matching.
- Benchmark dataset and error-handling test design.

### Planned Through Remaining Implementation

- PowerShell scripting.
- CSV-driven automation.
- Employee identity lifecycle management.
- Automated account provisioning.
- Automated account deactivation.
- Infrastructure automation.
- Input validation and error handling.
- Functional testing.
- Performance benchmarking.
- Automation execution documentation.
- Project acceptance evaluation.

---

## Project Documentation and Implementation Evidence

The following resources document the project's technical requirements, implementation decisions, infrastructure configuration, troubleshooting activities, and validation results.

| Resource | Description |
|---|---|
| [Project Requirements](docs/project-requirements.md) | Functional and technical requirements, project constraints, configuration history, and acceptance criteria. |
| [Implementation Journal](docs/implementation-journal.md) | Chronological record of implementation activities, technical decisions, challenges, and validation results. |
| [Original Infrastructure Evidence](screenshots/01-infrastructure-setup/README.md) | Historical HP laptop infrastructure provisioning, resource optimization, Windows Server deployment, troubleshooting, and operational stability evidence. |
| [Employee Test Datasets](data/README.md) | CSV schemas, benchmark design, error scenarios, and data integrity results. |
| [Automation Development Evidence](screenshots/03-automation-development/README.md) | Development environment and dataset validation evidence. |
| [Desktop Infrastructure Evidence](screenshots/02-desktop-infrastructure/README.md) | Desktop hardware assessment, virtualization deployment, Windows Server configuration, networking, Active Directory, DNS, and infrastructure validation evidence. |

Historical implementation evidence is retained to demonstrate the project's development, infrastructure decisions, and configuration changes.

### Implementation Evidence

A total of 50 screenshots have been captured across the infrastructure and automation development evidence collections. The two new dataset screenshots are prepared for the next repository commit.

| Evidence Collection | Screenshots |
|---|---|
| Original Infrastructure Setup | 31 |
| Desktop Infrastructure Deployment | 17 |
| Automation Development | 2 |
| **Total** | **50** |

#### Original Infrastructure Evidence

- VirtualBox installation and configuration.
- Virtual machine provisioning.
- Dynamic virtual storage verification.
- Host memory assessment and optimization.
- Virtual hardware configuration changes.
- Windows Server installation and initial operation.
- Server service health assessment.
- Windows system event investigation.
- Command-line operating system validation.
- Host power management investigation and configuration.
- Controlled virtual machine stability testing.
- Unexpected shutdown event validation.

Original screenshot numbering preserves the implementation sequence. Screenshots 18 and 19 were not captured during installation and have not been recreated.

#### Desktop Infrastructure Evidence

- Desktop hardware and resource validation.
- Hardware virtualization verification.
- VirtualBox installation.
- Virtual machine provisioning.
- Dynamic virtual disk validation.
- Windows Server configuration.
- Server hostname configuration.
- Isolated virtual network implementation.
- Static IPv4 and DNS configuration.
- Active Directory Domain Services installation.
- Active Directory forest and domain deployment.
- DNS server functionality.
- Domain controller diagnostic testing.
- Departmental organizational unit creation.
- Graphical Active Directory structure verification.

#### Automation Development Evidence

- Employee dataset inventory and record counts.
- Consolidated employee dataset integrity validation.

Sensitive information review and appropriate redaction are incorporated into the evidence preparation process.

Additional architecture diagrams, automation scripts, and testing documentation will be added throughout implementation.

---

## Project Cost

| Component | Additional Project Cost |
|---|---|
| Physical Virtualization Host | $0 |
| Oracle VirtualBox | $0 |
| Windows Server Evaluation | $0 |
| Windows PowerShell | $0 |
| GitHub Repository | $0 |
| Visual Studio Code and PowerShell Extension | $0 |
| Git for Windows | $0 |
| Project-Specific Hardware Purchases | $0 |
| **Total Additional Implementation Cost** | **$0** |

The desktop workstation was acquired as part of a separately planned personal hardware upgrade and was not purchased specifically for this project.

The project currently remains within its original zero-dollar additional implementation budget.

---

## Current Project Status

**In Development — Employee Lifecycle Automation Development**

### Completed Milestones

- Desktop infrastructure deployment.
- Windows Server 2022 installation and configuration.
- Isolated enterprise lab networking.
- Static IPv4 and DNS client configuration.
- Active Directory forest and domain deployment.
- Domain controller promotion.
- DNS server configuration and validation.
- Targeted domain controller health diagnostics.
- Departmental organizational unit implementation.
- Infrastructure documentation and evidence collection.
- PowerShell development environment configuration.
- Git installation, configuration, and repository cloning.
- Six fictional employee datasets and standard data integrity validation.
- Manual and automated benchmark dataset preparation.
- Error-handling test scenario preparation.

The infrastructure satisfies the targeted functional prerequisites for employee lifecycle automation development.

### Next Implementation Activities

1. Review, commit, and push the development checkpoint.
2. Establish consistent benchmarking procedures and timing boundaries.
3. Establish manual employee onboarding and offboarding performance baselines.
4. Develop the employee onboarding PowerShell script.
5. Develop the employee offboarding PowerShell script.
6. Implement input validation, error handling, and operation confirmation.
7. Perform functional and performance testing.
8. Evaluate results against the established acceptance criteria.

Sustained infrastructure performance, operating system update compliance, automation functionality, and project acceptance criteria remain pending formal evaluation.

Automation scripts, finalized architecture diagrams, testing results, and final project evaluation will be added as the project progresses.

---

## Disclaimer

This project is implemented within an isolated, simulated enterprise lab environment for educational and professional portfolio purposes.

All employee information used during development and testing will be fictional. No production infrastructure or organizational data is used.

The project demonstrates lab-based systems administration, Active Directory administration, and infrastructure automation capabilities rather than production enterprise deployment experience.

Sustained infrastructure performance under Active Directory and automation workloads remains pending validation.

Automation scripts, finalized architecture diagrams, testing results, and final project evaluation will be added as the project progresses.
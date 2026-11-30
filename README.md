# Active Directory Lifecycle Automation

PowerShell-based identity lifecycle automation for employee onboarding and offboarding in a simulated enterprise Windows Server environment.

![Project Status](https://img.shields.io/badge/Status-Functional%20Testing%20Complete-green)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-blue)
![Windows Server](https://img.shields.io/badge/Windows%20Server-2022-blue)
![Active Directory](https://img.shields.io/badge/Active%20Directory-AD%20DS-blue)
![VirtualBox](https://img.shields.io/badge/VirtualBox-7.2.22-blue)
![Git](https://img.shields.io/badge/Git-2.56.1-orange)
![VS Code](https://img.shields.io/badge/Editor-VS%20Code-blue)

**Project Status:** Technical implementation and functional testing complete

**Current Phase:** Implementation and Evaluation — final repository review pending

**Last Updated:** November 29, 2026

## Measured Lifecycle Results

| Operation | Manual (seconds) | Automated execution (seconds) | Reduction |
|---|---:|---:|---:|
| Onboarding (including recovery) | 1,148 | 54.18 | 95.28% |
| Offboarding | 258 | 1.33 | 99.48% |
| **Combined** | **1,406** | **55.51** | **96.05%** |

| Final validation metric | Result |
|---|---:|
| Valid automated onboarding requests | 10/10 (100%) |
| Valid automated offboarding requests | 10/10 (100%) |
| Independent onboarding configuration checks | 110/110 |
| Independent offboarding configuration checks | 150/150 |
| Combined independent configuration checks | 260/260 |
| Expected error-handling and safety outcomes | 23/23 |
| Final retained fictional employee accounts | 19, all disabled |
| Implementation evidence | 101 screenshots |
| Direct additional project cost | $0 |

The standard benchmark used nine automated employees for both operations. Final accuracy includes one additional valid employee from mixed-record testing, for ten unique automated employees and twenty account-operation verifications. The manual benchmark used a separate nine-employee cohort.

**Measurement limitation:** The 96.05% reduction compares recorded manual processing time with automated script execution time, including live onboarding recovery. Manual timing includes final verification; automated timing excludes separate independent verification, interruption, restart, diagnostics, troubleshooting and previews. This is not a fully equivalent end-to-end benchmark. The original independent onboarding result was 8/9; recovery and retesting achieved 9/9 for the standard cohort.

[Onboarding script](scripts/Invoke-EmployeeOnboarding.ps1) | [Offboarding script](scripts/Invoke-EmployeeOffboarding.ps1) | [Requirements evaluation](docs/project-requirements.md) | [Safety test results](testing/error-handling-results.md)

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
- Manual provisioning and deactivation of nine employee accounts.
- Measured manual performance baseline and documented data-entry discrepancy.
- CSV-driven PowerShell employee provisioning and departmental OU assignment.
- Secure interactive password entry, WhatIf previews and duplicate account prevention.
- Selective account recovery and repeatable independent configuration verification.
- Measured onboarding execution performance and documented initial failure and retest.
- CSV-driven account deactivation, identity matching, authorized OU safeguards and configuration preservation.
- Persistent pre-offboarding XML snapshot and reusable read-only verification.
- Mixed-record error handling, unauthorized OU rejection, explicit confirmation decline and final cleanup validation.

---

## Project Overview

This project focuses on automating employee onboarding and offboarding within a simulated enterprise Windows environment using PowerShell and Active Directory Domain Services (AD DS).

The solution is designed to reduce repetitive administrative tasks, improve account management consistency, and strengthen identity lifecycle management through standardized automation.

The project encompasses infrastructure provisioning, Windows Server administration, Active Directory configuration, PowerShell automation, performance testing, troubleshooting, and technical documentation.

The underlying Active Directory infrastructure has been successfully deployed and functionally validated. The development environment and employee datasets are complete. Manual onboarding and offboarding benchmarks are complete. Valid-record onboarding automation has been developed and independently verified following recovery. Standard offboarding automation has also been developed and independently verified. Mixed-record testing, unauthorized OU rejection and explicit confirmation decline have passed. Final evaluation documents the performance limitation and remaining repository review.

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
    F["PowerShell Onboarding<br/>Implemented"]
    G["Employee CSV Data<br/>Prepared and Validated"]
    H["IT Organizational Unit"]
    I["HR Organizational Unit"]
    J["Sales Organizational Unit"]
    K["Onboarding Results and Verification<br/>Implemented"]
    L["PowerShell Offboarding<br/>Implemented"]
    M["Offboarding Results and Verification<br/>Implemented"]

    A --> B
    B --> C
    B --> N
    N --- C
    C --> D
    C --> E
    C --> F
    G --> F
    F --> D
    G --> L
    C --> L
    L --> D
    L --> M
    D --> H
    D --> I
    D --> J
    F --> K

    classDef implemented fill:#dcfce7,stroke:#15803d,color:#14532d

    class A,B,N,C,D,E,H,I,J,G,F,K,L,M implemented
```

**Diagram Legend**

- Green: Implemented infrastructure, prepared data or demonstrated standard automation functionality.

The architecture diagram represents the implemented lab solution. Both automation components and their tested safety paths are operational.

---

## Employee Lifecycle Automation Workflow

```mermaid
flowchart TD
    A["Import Employee CSV"]
    B["Validate Employee Information"]
    C{"Lifecycle Operation"}
    D["Create Employee Account"]
    E["Assign Departmental OU"]
    F["Locate Account and Validate Identity / OU"]
    P{"ShouldProcess permits modification?"}
    Q["Preview or decline; report result"]
    R{"Already disabled?"}
    S["Skip and report"]
    T{"Identity and OU valid?"}
    U{"Existing account conflict?"}
    V{"ShouldProcess permits creation?"}
    G["Disable Employee Account"]
    H["Verify Account Configuration"]
    I["Report Operation Results"]
    J["Report Validation Error"]

    A --> B
    B -->|Valid| C
    B -->|Invalid| J
    C -->|Onboarding| U
    U -->|Yes| S
    U -->|No| V
    V -->|Yes| D
    V -->|No| Q
    D --> E
    E --> H
    C -->|Offboarding| F
    F --> T
    T -->|No| J
    T -->|Yes| R
    R -->|Yes| S
    R -->|No| P
    P -->|Yes| G
    P -->|No| Q
    G --> H
    H --> I
```

The diagram represents the high-level lifecycle design. Both valid-record branches are implemented. The diagram summarizes intended control flow, including duplicate detection, identity and OU checks, and ShouldProcess. Mixed-record rejection, skip, preview and success paths, unauthorized OU rejection and explicit confirmation decline have been validated. Runtime exception handling is implemented but was not deliberately fault-injected.

This is a high-level workflow, not a complete representation of every exception branch.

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
| GitHub Push Validation | Passed |

Windows PowerShell 5.1 is the script compatibility target. Both automation scripts and their independent verification scripts executed successfully on DC01 using Windows PowerShell 5.1.20348.558 for the standard datasets and applicable mixed-record tests.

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

### Initial Standard Dataset Validation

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

No passwords are stored in the datasets. Initial dataset validation does not establish automated account provisioning, deactivation, error-handling functionality, or performance improvement. Following manual onboarding, EMP014 was revised from Phillips / aphillips to Philips / aphilips in both manual datasets. The revised record was verified across both files; the original discrepancy and timing are retained.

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
- Sustained server performance under automation workloads: not evaluated.

### Automation Development

- [x] Establish the PowerShell development environment.
- [x] Configure Git and clone the GitHub repository.
- [x] Establish local project directory structure.
- [x] Create fictional employee CSV datasets.
- [x] Define employee account configuration standards.
- [x] Validate standard employee dataset integrity.
- [x] Prepare equivalent benchmark datasets and error-handling scenarios.
- [x] Validate GitHub push functionality.
- [x] Develop employee onboarding script.
- [x] Implement onboarding input validation, error handling and ShouldProcess support.
- [x] Validate onboarding syntax, deployment integrity and WhatIf behavior.
- [x] Develop reusable independent onboarding verification script.
- [x] Develop employee offboarding script.
- [x] Validate offboarding syntax, deployment integrity and WhatIf behavior.
- [x] Develop reusable independent offboarding verification script.
- [x] Implement input validation.
- [x] Implement error handling.
- [x] Implement operation confirmation.
- [x] Implement account management validation.
- [x] Document script execution procedures.

### Testing and Evaluation

- [x] Establish manual onboarding performance baseline.
- [x] Establish manual offboarding performance baseline.
- [x] Test standard automated onboarding.
- [x] Recover missing account and independently verify all nine accounts.
- [x] Compare measured onboarding execution time against manual baseline.
- [x] Test mixed-record onboarding and explicit Confirm behavior.
- [x] Test automated offboarding.
- [x] Validate standard account creation accuracy following recovery.
- [x] Validate standard onboarding organizational unit placement.
- [x] Validate account deactivation accuracy.
- [x] Perform mixed-record error handling tests.
- [x] Test unauthorized OU rejection and previously disabled account handling.
- [x] Test explicit offboarding confirmation and declined operations.
- [x] Document onboarding corrective actions and retest results.
- [x] Compare manual and automated performance.
- [x] Evaluate project acceptance criteria, retaining timing limitations.
- [x] Prepare final technical documentation; repository review pending.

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

### Manual Onboarding Data-Entry Discrepancy

Employee EMP014 was created with the surname Philips and username aphilips rather than the original Phillips and aphillips values. Both manual CSV datasets were revised to match the account, and the revised records were verified for consistency before offboarding.

The correction occurred outside the timed onboarding benchmark. The original 1,148-second measurement and the identified discrepancy are retained. This illustrates the importance of consistent input processing and attribute verification; the correction does not retroactively establish perfect original record accuracy.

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

Sustained resource utilization and comparative infrastructure workload testing were not performed and are outside the completed functional evaluation.

---

## Manual Employee Lifecycle Benchmark Results

**Benchmark Date:** November 29, 2026

Nine fictional employees (EMP010–EMP018) were manually provisioned and subsequently disabled using Active Directory Users and Computers (ADUC). PowerShell was used for final verification. The automated cohort (EMP001–EMP009) has since been provisioned and independently verified; it has since been successfully disabled and independently verified. Both standard cohorts remain disabled.

| Metric | Onboarding | Offboarding | Combined |
|---|---:|---:|---:|
| Requested operations | 9 | 9 | 18 |
| Successful operations | 9 | 9 | 18 |
| Elapsed time (MM:SS) | 19:08 | 04:18 | 23:26 |
| Elapsed seconds | 1,148 | 258 | 1,406 |
| Average seconds per operation | 127.56 | 28.67 | 78.11 |
| Reported operation success | 100% | 100% | 100% |
| Identified discrepancies | 1 | 0 | 1 |

Original onboarding record accuracy was 88.89% based on the reported verification and one identified discrepancy. Account creation success is distinct from attribute accuracy. All nine manual accounts were reported disabled and retained in their original OUs.

### Automation Performance Targets

| Process | Manual baseline (seconds) | Maximum automated time (seconds) | Target reduction |
|---|---:|---:|---:|
| Onboarding | 1,148 | 574 | 50% |
| Offboarding | 258 | 129 | 50% |
| Combined | 1,406 | 703 | 50% |

Timing includes request processing, account configuration and final verification, but excludes tool preparation, screenshots and documentation. Each manual benchmark was a single stopwatch-measured execution. The post-benchmark EMP014 correction time was not measured. Both automated execution results are documented below.

[Detailed benchmark results](testing/manual-baseline-results.md) | [Manual benchmark evidence](screenshots/04-manual-baseline/README.md)

---

## Automated Employee Onboarding Results

**Validation date:** November 29, 2026

### Implemented Functionality

The [onboarding script](scripts/Invoke-EmployeeOnboarding.ps1) imports CSV records, validates required fields and departments, maps departmental OUs, checks existing accounts by username, employee ID and UPN, prompts for a secure temporary password, provisions accounts and verifies eleven configuration attributes. It returns structured results and processing measurements.

### Execution Instructions

Run from the deployed lab directory on DC01 using Windows PowerShell 5.1 and appropriate Active Directory permissions. Deploy the scripts and fictional dataset to the corresponding subdirectories first. These commands are for a fresh authorized lab cohort; do not rerun the live benchmark against the completed disabled cohort. Create C:\ADLifecycle\scripts, data, testing and logs directories as needed, and copy the corresponding repository scripts and CSV files into them. The scripts target the documented lab domain and DC; review configuration before using another environment.

```powershell
Set-Location "C:\ADLifecycle"
.\scripts\Invoke-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv" -WhatIf
$OnboardingResults = .\scripts\Invoke-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv"
$IndependentVerification = .\testing\Test-EmployeeOnboarding.ps1 -CsvPath ".\data\employees-onboarding.csv"
```

The live command creates missing valid accounts. The verification command is read-only. Run verification before offboarding because enabled status is one of the required onboarding checks. A shared temporary password is a lab-only simplification, not a production recommendation.

### Validation and Recovery

| Test | Actual result | Status |
|---|---|---|
| Source syntax validation | Zero errors | Passed |
| Normalized source/deployed script hash | Matched | Passed |
| WhatIf preview and retest | 9 previewed, zero creations | Passed |
| Initial live execution | 9 reported successes, 99/99 internal checks | Passed (script-reported) |
| Initial independent verification | 8/9 accounts, 88/99 checks | Failed |
| Targeted domain controller diagnostics | All five tests passed | Passed |
| Recovery preview | 8 skipped, 1 previewed | Passed |
| Live recovery | 8 skipped, 1 created, 11/11 checks | Passed |
| Final independent verification | 9/9 accounts, 99/99 checks | Passed on retest |
| Reusable verification script | 9/9 accounts, 99/99 checks | Passed |
| Mixed-record error handling | Expected outcomes achieved; valid record 11/11 checks | Passed |
| Explicit Confirm behavior | Declined creation; no account created | Passed |

EMP009 was missing during independent verification after a VM restart. The cause remains undetermined. The original dataset was rerun without modification, and duplicate detection allowed the script to create only the missing account. Final verification confirmed all nine accounts, including enabled status, required password change and OU placement. Interactive authentication and long-term persistence were not established.

### Performance Comparison

| Metric | Initial execution | Combined execution with recovery |
|---|---:|---:|
| Manual baseline (seconds) | 1,148 | 1,148 |
| Automated execution (seconds) | 38.62 | 54.18 |
| Execution time saved (seconds) | 1,109.38 | 1,093.82 |
| Execution time reduction | 96.64% | 95.28% |

Recovery execution took 15.56 seconds. Both measured execution durations are below the 574-second onboarding target. The manual timing includes final verification, whereas automated timing includes internal verification but excludes independent verification and interruption overhead. These single-run measurements are not a production-scale or end-to-end benchmark.

[Detailed onboarding results](testing/automated-onboarding-results.md) | [Final independent verification](screenshots/03-automation-development/15-onboarding-final-independent-verification.png) | [Reusable verification evidence](screenshots/03-automation-development/16-onboarding-reusable-verification-execution.png)

---

## Automated Employee Offboarding Results

**Validation date:** November 29, 2026

### Implemented Functionality

The [offboarding script](scripts/Invoke-EmployeeOffboarding.ps1) validates CSV requests, matches employee IDs and usernames, restricts processing to direct members of the IT, HR and Sales OUs, detects already-disabled accounts, supports WhatIf and Confirm, and disables accounts using Disable-ADAccount. It verifies fifteen configuration checks per employee and returns structured results and timing measurements. Unauthorized OU rejection and explicit confirmation decline were subsequently validated.

### Execution Instructions

The following sequence documents the completed standard benchmark and is intended for a fresh, authorized lab cohort that is enabled before offboarding. Do not rerun the live benchmark or overwrite the original snapshot in the current lab. Deploy the scripts and fictional dataset first. Use Windows PowerShell 5.1 on DC01 with appropriate AD permissions.

```powershell
Set-Location "C:\ADLifecycle"
Import-Module ActiveDirectory
$Requests = Import-Csv ".\data\employees-offboarding.csv"
$PreOffboardingAccounts = foreach ($Request in $Requests) {
    $Account = Get-ADUser -Identity $Request.Username -Server DC01 `
        -Properties EmployeeID,Department,Title,DisplayName,UserPrincipalName,MemberOf,pwdLastSet -ErrorAction Stop
    if ($Account.EmployeeID -cne $Request.EmployeeID -or
        $Account.SamAccountName -cne $Request.Username -or -not $Account.Enabled) {
        throw "Unexpected identity or account state: $($Request.Username)"
    }
    $Account
}
if (@($PreOffboardingAccounts).Count -ne 9) { throw "Unexpected cohort size" }
$SnapshotPath = ".\logs\pre-offboarding-configuration.xml"
if (Test-Path -LiteralPath $SnapshotPath) { throw "Snapshot already exists; preserve it." }
$PreOffboardingAccounts | Select-Object EmployeeID,SamAccountName,Enabled,ObjectGUID,SID,DistinguishedName,GivenName,Surname,DisplayName,UserPrincipalName,Department,Title,MemberOf,pwdLastSet,Name |
    Export-Clixml -LiteralPath $SnapshotPath -Depth 5 -NoClobber
$OffboardingPreview = .\scripts\Invoke-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv" -WhatIf -Verbose
```

Review the preview, confirm all nine accounts remain enabled and validate the saved snapshot before proceeding. Only in the authorized fresh lab cohort, run:

```powershell
$OffboardingResults = .\scripts\Invoke-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv"
$IndependentOffboardingVerification = .\testing\Test-EmployeeOffboarding.ps1 -CsvPath ".\data\employees-offboarding.csv" -SnapshotPath ".\logs\pre-offboarding-configuration.xml"
```

The verifier is read-only. Raw snapshots remain local and are excluded from GitHub. The example is a documented lab procedure, not a production deployment guide.

### Validation Results

| Test | Actual result | Status |
|---|---|---|
| Source and deployed script syntax | Zero errors | Passed |
| Normalized script and dataset SHA-256 | Source and deployed content matched | Passed |
| Pre-deactivation validation | 9 enabled accounts | Passed |
| Persistent snapshot | 9 enabled accounts; 49,808 bytes | Passed |
| WhatIf preview | 9 previewed; 0 attempted; 1.42 seconds | Passed |
| Independent preview verification | 9 enabled; 0 disabled | Passed |
| Live offboarding | 9 successful; 135/135 internal checks | Passed |
| Independent account verification | 9 retained and disabled | Passed |
| Independent configuration verification | 135/135 checks | Passed |
| Reusable verification script | 9/9 employees; 135/135 checks | Passed |
| Mixed requests, unauthorized OU and explicit Confirm | Expected outcomes achieved; valid mixed record 15/15 checks | Passed |

The fifteen checks cover disabled status and preservation of fourteen selected properties: object GUID, employee ID, SAM account name, distinguished name, given name, surname, display name, UPN, department, title, direct group membership, pwdLastSet, account name and SID. Direct group membership does not establish effective or nested membership; pwdLastSet does not establish password contents. The exact verifier hash and separate server parser output were not retained.

### Performance Comparison

| Metric | Result |
|---|---:|
| Manual baseline | 258.00 seconds |
| Automated execution | 1.33 seconds |
| Execution time saved | 256.67 seconds |
| Execution time reduction | 99.48% |
| Final employee accuracy | 100% |
| Final configuration accuracy | 100% |

No corrective offboarding execution was required. Account disabling does not establish immediate termination of existing authenticated sessions. OU safeguards are application-level controls, not permission boundaries. The single-run laboratory results do not establish enterprise-scale performance or equivalent end-to-end timing.

[Detailed offboarding results](testing/automated-offboarding-results.md) | [Benchmark evidence](screenshots/03-automation-development/22-offboarding-benchmark-execution.png) | [Independent verification](screenshots/03-automation-development/24-offboarding-independent-configuration-verification.png) | [Reusable verification evidence](screenshots/03-automation-development/25-offboarding-reusable-verification-execution.png)

---

## Repository Structure

```text
active-directory-lifecycle-automation/
├── README.md
├── .gitignore
├── data/                  # Six fictional CSV datasets and documentation
├── docs/                  # Requirements and implementation journal
├── scripts/
│   ├── Invoke-EmployeeOnboarding.ps1
│   └── Invoke-EmployeeOffboarding.ps1
├── testing/
│   ├── Test-EmployeeOnboarding.ps1
│   ├── Test-EmployeeOffboarding.ps1
│   ├── manual-baseline-results.md
│   ├── automated-onboarding-results.md
│   ├── automated-offboarding-results.md
│   └── error-handling-results.md
└── screenshots/           # Four evidence directories
```

Local logs and raw snapshots are excluded from version control.

---

## Success Criteria

| Metric | Target | Actual result | Status |
|---|---|---|---|
| Processing time reduction | At least 50% | 96.05% combined measured execution reduction | Partially verified — timing boundaries differ |
| Valid employee account creation and OU placement | 100% | 10/10 after recovery and mixed-record testing | Passed |
| Valid employee account deactivation | 100% | 10/10 retained and disabled | Passed |

See the [final requirements evaluation](docs/project-requirements.md) for detailed status classifications. Initial failures and retests are retained separately.

## Error Handling and Safety Validation

| Scenario | Expected and observed outcome |
|---|---|
| Mixed onboarding preview | 3 rejected, 1 skipped, 1 previewed; no changes |
| Mixed onboarding live | 3 rejected, 1 skipped, 1 successful; 11/11 independent checks |
| Mixed offboarding preview | 3 rejected, 1 skipped, 1 previewed; no status changes |
| Mixed offboarding live | 3 rejected, 1 skipped, 1 successful; 15/15 independent checks |
| Unauthorized OU | 1 rejected; enabled account preserved |
| Offboarding confirmation declined | 1 declined; enabled account preserved |
| Onboarding confirmation declined | 1 declined; no account created |

All 23 expected request outcomes passed. The mixed-record tests demonstrate validation of unsupported departments, missing fields, duplicate identities, nonexistent accounts, mismatched employee IDs and already-disabled accounts while allowing valid requests to proceed.

Temporary safety objects were removed after testing. Final validation confirmed 19 retained employee accounts, all disabled, no temporary test accounts, no SafetyTesting OU, both local snapshots retained, and AD DS, DNS and AD Web Services running.

[Detailed error-handling results](testing/error-handling-results.md) | [Automation evidence index](screenshots/03-automation-development/README.md) | [Final lab validation](screenshots/03-automation-development/43-final-lab-environment-validation.png)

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

Onboarding uses secure interactive password entry, duplicate checks and WhatIf previews. No password is embedded in the script or dataset. Offboarding identity and OU checks are implemented and standard deactivation passed. Unauthorized OU rejection, explicit confirmation decline and mixed-record error handling passed targeted validation.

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
- Manual employee account provisioning and deactivation.
- Employee identity, account attribute and OU verification.
- Account password-change requirement configuration.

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
- Local commits and authenticated GitHub push validation.

#### PowerShell Development and Data Validation

- Visual Studio Code and PowerShell extension configuration.
- CSV import and PowerShell object processing.
- Employee identifier and username uniqueness validation.
- Departmental distribution and required field validation.
- Employee identity matching.
- Benchmark dataset and error-handling test design.
- Manual performance benchmarking and quantitative analysis.
- Post-benchmark discrepancy documentation and dataset revision.

#### PowerShell Automation and Quality Assurance

- Modular PowerShell scripting and CSV-driven account provisioning.
- Active Directory account lookup, attribute assignment and OU mapping.
- SecureString password input and ShouldProcess safety previews.
- Duplicate prevention and selective recovery.
- Syntax validation and normalized SHA-256 deployment integrity checks.
- Structured results, execution timing and accuracy calculations.
- Read-only independent verification and documented retesting.
- GUID-based account deactivation and identity/OU validation.
- XML configuration snapshots, selected attribute preservation and independent comparison.

### Additional Demonstrated Competencies

- Mixed-record validation and continued processing of valid requests.
- Unauthorized OU rejection and already-disabled account handling.
- Explicit confirmation decline and independent safety verification.
- Controlled temporary test object cleanup and final environment validation.
- Requirements traceability and qualified performance evaluation.

---

## Project Documentation and Implementation Evidence

The following resources document the project's technical requirements, implementation decisions, infrastructure configuration, troubleshooting activities, and validation results.

| Resource | Description |
|---|---|
| [Project Requirements](docs/project-requirements.md) | Functional and technical requirements, project constraints, configuration history, and acceptance criteria. |
| [Implementation Journal](docs/implementation-journal.md) | Chronological record of implementation activities, technical decisions, challenges, and validation results. |
| [Original Infrastructure Evidence](screenshots/01-infrastructure-setup/README.md) | Historical HP laptop infrastructure provisioning, resource optimization, Windows Server deployment, troubleshooting, and operational stability evidence. |
| [Manual Benchmark Results](testing/manual-baseline-results.md) | Measured manual processing times, accuracy observation, methodology, limitations and automation targets. |
| [Manual Benchmark Evidence](screenshots/04-manual-baseline/README.md) | Ten screenshots supporting manual provisioning, deactivation and verification. |
| [Employee Test Datasets](data/README.md) | CSV schemas, benchmark design, error scenarios, and data integrity results. |
| [Automation Development Evidence](screenshots/03-automation-development/README.md) | Dataset, onboarding and offboarding deployment, benchmarks, recovery and verification evidence. |
| [Onboarding Automation](scripts/Invoke-EmployeeOnboarding.ps1) | CSV-driven employee account provisioning script. |
| [Independent Onboarding Verification](testing/Test-EmployeeOnboarding.ps1) | Reusable read-only configuration validation script. |
| [Automated Onboarding Results](testing/automated-onboarding-results.md) | Initial results, discrepancy, recovery, performance and final verification. |
| [Offboarding Automation](scripts/Invoke-EmployeeOffboarding.ps1) | CSV-driven account deactivation script. |
| [Independent Offboarding Verification](testing/Test-EmployeeOffboarding.ps1) | Read-only snapshot comparison script. |
| [Automated Offboarding Results](testing/automated-offboarding-results.md) | Safety, benchmark, configuration preservation and verification results. |
| [Error-Handling Results](testing/error-handling-results.md) | Mixed-record tests, safety safeguards, independent verification and cleanup. |
| [Desktop Infrastructure Evidence](screenshots/02-desktop-infrastructure/README.md) | Desktop hardware assessment, virtualization deployment, Windows Server configuration, networking, Active Directory, DNS, and infrastructure validation evidence. |

Historical implementation evidence is retained to demonstrate the project's development, infrastructure decisions, and configuration changes.

### Implementation Evidence

A total of 101 screenshots have been collected across four evidence directories. The latest automation inventory confirmed 43 nonzero screenshot files; other directory counts are carried forward. Final repository filename and sensitive-information review remain pending.

| Evidence Collection | Screenshots |
|---|---|
| Original Infrastructure Setup | 31 |
| Desktop Infrastructure Deployment | 17 |
| Automation Development | 43 |
| Manual Benchmarking | 10 |
| **Total** | **101** |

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
- Onboarding syntax and deployment validation.
- WhatIf preview and retest.
- Automated onboarding benchmark and account configuration evidence.
- Missing account discrepancy, recovery preview and live recovery.
- Final independent verification and reusable verification execution.
- Offboarding syntax, deployment and pre-deactivation validation.
- Offboarding WhatIf preview and independent safety verification.
- Live offboarding benchmark and independent account/configuration verification.
- Reusable offboarding verification execution.
- Mixed-record previews and live execution, independent verification and account preservation.
- Unauthorized OU rejection, confirmation decline and final environment validation.

#### Manual Benchmark Evidence

- Departmental manual account creation.
- Employee account attribute verification.
- Pre-offboarding enabled account verification.
- Departmental disabled account evidence.
- Final disabled account status and OU verification.

Sensitive information review and appropriate redaction are incorporated into the evidence preparation process.

The architecture and workflow diagrams are embedded above. Final evidence includes mixed-record testing, unauthorized OU rejection, confirmation decline and cleanup.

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

The completed technical implementation remained within its original zero-dollar direct additional implementation budget.

---

## Current Project Status

**Technical implementation and functional testing complete — final repository review pending.**

All planned lab automation functionality, standard benchmarks, mixed-record testing, targeted safeguards and final environment cleanup have been completed. The final requirements evaluation records two passed original acceptance criteria and one partially verified performance criterion.

### Remaining Repository Activities

- Review documentation links, architecture/workflow diagrams and execution instructions.
- Review staged files and evidence for credentials or sensitive information before committing.
- Confirm screenshot filenames, commit the final checkpoint and push to GitHub.

### Evaluation Limitations

- Single-run, small-cohort lab benchmarks with unequal timing boundaries; no production-scale or equivalent end-to-end performance claim.
- Initial independent onboarding discrepancy resolved by selective recovery; root cause remains unknown.
- No deliberate runtime exception fault injection, concurrent modification testing or comprehensive long-term persistence testing.
- Account disabling does not prove immediate termination of existing authenticated sessions; password contents and interactive authentication were not tested.
- OU safeguards are application-level controls, not directory permission boundaries.
- Network isolation was assessed through configuration inspection; sustained infrastructure stability and OS update compliance were not evaluated.
- Windows Server evaluation licensing limits lab installation duration.
- Final repository review is not yet complete; no comprehensive credential-exposure audit is claimed.

---

## Disclaimer

This project is implemented within an isolated, simulated enterprise lab environment for educational and professional portfolio purposes.

All employee information used during development and testing is fictional. No production infrastructure or organizational data is used.

The project demonstrates lab-based systems administration, Active Directory administration, and infrastructure automation capabilities rather than production enterprise deployment experience.

Sustained infrastructure performance under Active Directory and automation workloads was not evaluated.

The final requirements evaluation records the demonstrated results and remaining limitations.

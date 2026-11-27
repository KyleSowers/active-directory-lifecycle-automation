# Active Directory Lifecycle Automation

PowerShell-based identity lifecycle automation for employee onboarding and offboarding in a simulated enterprise Windows Server environment.

![Project Status](https://img.shields.io/badge/Status-In%20Development-yellow)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-blue)
![Windows Server](https://img.shields.io/badge/Windows%20Server-2022-blue)
![Active Directory](https://img.shields.io/badge/Active%20Directory-AD%20DS-blue)
![VirtualBox](https://img.shields.io/badge/VirtualBox-7.2.22-blue)

**Current Phase:** Infrastructure Deployment and Validation

**Last Updated:** November 27, 2026

## Project Highlights

- Enterprise identity lifecycle management using Active Directory and PowerShell.
- Windows Server infrastructure provisioning and virtualization.
- Command-line system administration and configuration validation.
- Host resource optimization and technical troubleshooting.
- Host power management configuration and command-line verification.
- Windows system event log analysis and incident investigation.
- Controlled virtual machine operational stability testing.
- CSV-driven employee account automation (planned).
- Quantitative performance and accuracy testing (planned).
- Zero-dollar additional implementation budget.


## Project Overview

This project focuses on automating employee onboarding and offboarding within a simulated enterprise Windows environment using PowerShell and Active Directory Domain Services (AD DS).

The solution is designed to reduce repetitive administrative tasks, improve account management consistency, and strengthen identity lifecycle management through standardized automation.

The project encompasses infrastructure provisioning, Windows Server administration, Active Directory configuration, PowerShell automation, performance testing, troubleshooting, and technical documentation.


## Business Problem

Manual employee account management can introduce administrative delays, inconsistent account configuration, and security risks associated with accounts that remain active after employee separation.

This project simulates a small business with approximately 50 employees across three departments:

- Information Technology (IT)
- Human Resources (HR)
- Sales

The proposed solution uses CSV-driven PowerShell automation to standardize employee account creation, departmental organizational unit placement, and account deactivation.


## Project Objectives

- Automate employee account creation.
- Automate departmental organizational unit placement.
- Automate employee account deactivation.
- Implement error handling and execution confirmation.
- Reduce repetitive administrative workload.
- Compare manual and automated processing times.
- Validate account management accuracy.
- Maintain a zero-dollar additional implementation budget.


## Planned System Architecture

The following diagram represents the intended lab architecture. Active Directory, DNS, and automation components remain pending implementation.

```mermaid
flowchart TD
    A["HP Physical Host<br/>Windows 11 Home"]
    B["Oracle VirtualBox"]
    C["DC01 Virtual Machine<br/>Windows Server 2022"]
    D["Active Directory Domain Services"]
    E["DNS"]
    F["PowerShell Automation"]
    G["Employee CSV Data"]
    H["IT Organizational Unit"]
    I["HR Organizational Unit"]
    J["Sales Organizational Unit"]
    K["Operation Results and Validation"]

    A --> B
    B --> C
    C --> D
    C --> E
    C --> F
    G --> F
    F --> D
    D --> H
    D --> I
    D --> J
    F --> K
```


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

These diagrams describe the planned solution rather than a completed production environment. Final architecture and workflow documentation will reflect the validated implementation.


## Lab Environment


### Physical Host

| Component | Specification |
|---|---|
| Host | HP laptop |
| Host Operating System | Windows 11 Home 25H2 |
| Processor | Intel Core i3-1125G4 |
| Processor Architecture | x64 |
| Physical Cores | 4 |
| Logical Processors | 8 |
| Physical Memory | 8 GB DDR4 |
| Memory Speed | 3200 MT/s |
| Storage | 256 GB NVMe SSD |
| Hardware Virtualization | Enabled |


### Virtual Environment

| Component | Specification |
|---|---|
| Hypervisor | Oracle VirtualBox 7.2.22 |
| Virtual Machine Name | DC01 |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| OS Build | 20348 |
| Virtual CPUs | 2 |
| Virtual Memory | 3072 MB |
| Virtual Storage | 80 GB |
| Disk Format | VDI |
| Storage Allocation | Dynamically allocated |
| Current Network Mode | NAT |
| Planned Server Roles | AD DS and DNS |

The virtual machine memory allocation was reduced from 4096 MB to 3072 MB following host resource assessments and performance troubleshooting.

Windows Server installation and initial operation have been successfully validated using the revised configuration.

Host power management settings were subsequently optimized to reduce the risk of inactivity-related virtual machine interruptions.

A controlled operational stability assessment confirmed continued guest accessibility, an unchanged operating system boot time, and no new unexpected shutdown events within the queried validation window.

The infrastructure has been accepted for continued server configuration. Sustained performance under Active Directory and automation workloads remains pending validation.


## Technologies

| Technology | Application |
|---|---|
| Windows Server 2022 | Server operating system |
| Oracle VirtualBox | Infrastructure virtualization |
| VBoxManage | Command-line virtualization administration |
| Windows PowerShell | System administration and automation |
| Active Directory Domain Services | Centralized identity management |
| DNS | Active Directory name resolution |
| CSV | Structured employee account information |
| Git and GitHub | Version control and technical documentation |
| Windows Task Manager | Resource monitoring and performance assessment |
| Server Manager | Server administration and health monitoring |

Active Directory, DNS, and employee lifecycle automation remain pending implementation.


## Project Methodology

This project follows a simplified Systems Development Life Cycle (SDLC):

1. Planning
2. Analysis
3. Design
4. Development
5. Testing
6. Implementation and Evaluation


Technical decisions, configuration changes, troubleshooting activities, and validation results are recorded throughout implementation.


## Implementation Progress


### Infrastructure Deployment

- [x] Evaluate hardware and processor compatibility.
- [x] Select virtualization host and hypervisor.
- [x] Establish GitHub repository and project documentation.
- [x] Install Oracle VirtualBox.
- [x] Obtain Windows Server installation media.
- [x] Provision virtual machine.
- [x] Validate dynamic virtual storage.
- [x] Assess and optimize host memory utilization.
- [x] Adjust virtual hardware configuration.
- [x] Validate virtual machine startup.
- [x] Install Windows Server 2022.
- [x] Configure the built-in Administrator account.
- [x] Validate initial operating system functionality.
- [x] Assess initial server service alerts.
- [x] Review unexpected shutdown events.
- [x] Validate operating system configuration using PowerShell.
- [x] Review host power management settings.
- [x] Investigate supported host sleep states and power events.
- [x] Optimize host power management configuration.
- [x] Validate revised power settings using PowerShell.
- [x] Conduct controlled virtual machine stability testing.
- [x] Validate unexpected shutdown event status.
- [x] Document infrastructure operational acceptance.
- [ ] Verify operating system update status.
- [ ] Configure server hostname.
- [ ] Configure and validate isolated lab networking.
- [ ] Configure static IP addressing.


### Active Directory Deployment

- [ ] Install Active Directory Domain Services.
- [ ] Configure DNS.
- [ ] Promote Windows Server to a domain controller.
- [ ] Create departmental organizational units.
- [ ] Validate Active Directory functionality.
- [ ] Validate Active Directory PowerShell module.
- [ ] Assess server performance under Active Directory workloads.


### Automation Development

- [ ] Create fictional employee CSV datasets.
- [ ] Develop employee onboarding script.
- [ ] Develop employee offboarding script.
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


## Technical Challenges and Solutions


### Processor Architecture Compatibility

The original virtualization host was an Apple MacBook Pro with an ARM64 processor.

The intended x64 Windows Server installation would require processor emulation, introducing potential performance limitations and additional configuration complexity.

An existing x64 HP laptop was selected to support native virtualization without additional hardware purchases.


### Host Memory Constraints

Initial host resource assessments identified elevated physical memory utilization.

Nonessential startup applications were disabled, and host resource availability was reassessed.

Available physical memory increased from approximately 1.7 GB to 3.1 GB following startup optimization.

The virtual machine memory allocation was subsequently reduced from 4096 MB to 3072 MB.

Windows Server installation and initial operation were successfully validated using the revised configuration.


### Server Health Assessment

Initial Server Manager service alerts and critical system events were investigated before proceeding with Active Directory deployment.

Two historical Kernel-Power Event ID 41 entries and an Event ID 6008 entry were identified during the investigation.

Service configurations were retained where no immediate corrective action was required.

Graceful operating system shutdown and restart procedures were established to reduce the risk of future unexpected shutdowns.

Historical system events were retained for troubleshooting and documentation purposes.

The cause of the initial unexpected shutdown remains unconfirmed.

Supporting evidence and detailed investigation results are maintained in the implementation journal.


### Host Power Management and Operational Stability

The physical host was originally configured to enter sleep after 10 minutes of inactivity while connected to AC power.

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

The infrastructure was accepted for continued implementation, with ongoing monitoring planned during Active Directory deployment and automation testing.


### Infrastructure Performance

| Metric | Before VM Startup | After Windows Server Installation |
|---|---|---|
| CPU Utilization | 1% | 4% |
| Host Memory Utilization | 58% | 87% |
| Available Host Memory | 3.2 GB | 993 MB |
| Disk Utilization | 1% | 0% |

These measurements represent individual observations rather than sustained performance benchmarks.

Additional resource utilization and performance testing will be conducted following Active Directory deployment.


## Success Criteria

| Metric | Target | Actual Result | Status |
|---|---|---|---|
| Account Management Processing Time Reduction | At least 50% | Not measured | Pending |
| Employee Account Creation Accuracy | 100% | Not measured | Pending |
| Departmental OU Placement Accuracy | 100% | Not measured | Pending |
| Employee Account Deactivation Accuracy | 100% | Not measured | Pending |

Manual and automated processing times will be measured and compared under comparable test conditions.

Initial test results, corrective actions, and retest results will be documented separately.


## Security Considerations

- Isolated virtual lab environment (pending final configuration and validation).
- Fictional employee information.
- No production systems or organizational data.
- No credentials stored in the repository.
- Controlled account creation and deactivation.
- Validation of account management operations.
- Restricted network exposure.
- Graceful server shutdown and restart procedures.

The final isolated lab network configuration remains pending implementation and validation.


## Technical Competencies


### Demonstrated During Implementation

- Infrastructure Provisioning
- Virtualization Administration
- Virtual Storage Management
- Windows Server Installation
- Windows PowerShell Administration
- Capacity Planning
- System Resource Monitoring
- Technical Troubleshooting
- Configuration Management
- System Validation
- Incident Investigation
- Windows Event Log Analysis
- Host Power Management
- Operational Stability Testing
- Infrastructure Configuration Verification
- Risk Management
- Technical Documentation
- Version Control


### Planned Through Remaining Implementation

- Active Directory Administration
- Identity and Access Management (IAM)
- DNS Administration
- Organizational Unit Management
- PowerShell Scripting
- Infrastructure Automation
- Employee Identity Lifecycle Management
- Functional Testing
- Performance Benchmarking
- Error Handling and Validation


## Project Documentation and Implementation Evidence

The following resources document the project's technical requirements, implementation decisions, infrastructure configuration, troubleshooting activities, and validation results.

| Resource | Description |
|---|---|
| [Project Requirements](docs/project-requirements.md) | Functional and technical requirements, project constraints, and acceptance criteria. |
| [Implementation Journal](docs/implementation-journal.md) | Chronological record of implementation activities, technical decisions, challenges, and validation results. |
| [Infrastructure Setup Evidence](screenshots/01-infrastructure-setup/README.md) | Indexed collection of 31 screenshots documenting infrastructure provisioning, resource optimization, Windows Server deployment, system health assessment, host power management, and operational stability validation. |

Additional documentation and implementation evidence will be added as Active Directory deployment, PowerShell automation, and functional testing are completed.


## Implementation Evidence

A total of 31 screenshots have been captured and uploaded to document infrastructure implementation and validation activities.

Evidence includes:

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

Screenshot numbering preserves the original implementation sequence. Screenshots 18 and 19 were not captured during installation and have not been recreated.

Sensitive information review and appropriate redaction were incorporated into the evidence preparation process.

Additional architecture diagrams, automation scripts, sample datasets, and testing documentation will be added throughout implementation.


## Project Cost

| Component | Additional Cost |
|---|---|
| Existing Physical Host | $0 |
| Oracle VirtualBox | $0 |
| Windows Server Evaluation | $0 |
| Windows PowerShell | $0 |
| GitHub Repository | $0 |
| Additional Hardware Purchases | $0 |
| Total Additional Implementation Cost | $0 |

The project currently remains within its original zero-dollar additional implementation budget.


## Current Project Status

**In Development — Infrastructure Deployment and Validation**

Windows Server has been successfully installed, and its initial operating system configuration has been validated.

Host resource optimization, power management configuration, system event investigation, and controlled operational stability testing have been completed.

The infrastructure has been accepted for continued server configuration.

The next implementation activities include:

- Server hostname configuration.
- Operating system update verification.
- Isolated lab network configuration.
- Static IP address configuration.
- Active Directory Domain Services deployment.
- DNS configuration.
- Organizational unit configuration.

Sustained infrastructure performance under Active Directory and automation workloads remains pending validation.

Automation scripts, finalized architecture diagrams, testing results, and final project evaluation will be added as the project progresses.

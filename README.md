# active-directory-lifecycle-automation

PowerShell-based employee onboarding and off-boarding automation using Windows Server, Active Directory Domain Services, and CSV-driven identity lifecycle management.

**Project Status:** In Development - Infrastructure Deployment and Validation

**Last Updated:** November 27, 2026


## Project Overview

This project focuses on automating employee onboarding and off-boarding within a simulated enterprise Windows environment using PowerShell and Active Directory Domain Services (AD DS).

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
- Maintain a zero-dollar additional implementation budget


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
| Virtual Machine | DC01 |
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

This project follows a simplfied Systems Development Life Cycle (SDLC):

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
- [ ] Review host power management settings.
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

Service configurations were retained where no immediate corrective action was required.

Unexpected shutdown events were reviewed, and graceful virtual machine shutdown procedures were established.

The cause of the initial unexpected shutdown remains unconfirmed.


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

- Isolated virtual lab environment.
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

## Project Documentation

| Document | Description |
|---|---|
| [Project Requirements](docs/project-requirements.md) | Business requirements, functional requirements, technical specifications, acceptance criteria, and requirements tracking. |
| [Implementation Journal](docs/implementation-journal.md) | Implementation activities, technical decisions, troubleshooting procedures, configuration changes, and validation results. |

Additional architecture diagrams, automation scripts, sample datasets, screenshots, and testing documentation will be added throughout implementation.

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

Windows Server has been successfully installed and its initial operating system configuration has been validated.

The next implementation activities include host power management review, server hostname configuration, lab networking, and Active Directory Domain Services deployment.

Automation scripts, architecture diagrams, testing results, and final project evaluation will be added as the project progresses.

This project is intended for educational purposes and controlled infrastructure experimentation. It is not intended for direct production deployment without additional security, operational, and organizational review.

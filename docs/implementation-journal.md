# Implementation Journal


## Purpose

This journal documents the implementation of the Active Directory Lifecycle Automation project throughout the Systems Development Life Cycle (SDLC).

Entries record technical activities, implementation decisions, challenges, corrective actions, configuration changes, and validation results.


---


## November 25, 2026

**SDLC Phase:** Planning


### Activities Completed

- Reviewed the original project proposal.
- Established project scope and technical requirements.
- Identified measurable acceptance criteria.
- Evaluated available hardware.
- Selected a virtualization host.
- Selected virtualization software.
- Created the GitHub repository.
- Established project README documentation.
- Documented project requirementa.


### Initial Hardware Assessment

The original project proposal identified a MacBook Pro as the intended host for the Windows Server virtual machine.

| Component | Specification |
|---|---|
| Host | Apple MacBook Pro |
| Processor | Apple M2 Pro |
| Architecture | ARM64 |
| Memory | 16GB |
| Operating System | macOS Tahoe 26.6.2 |


### Technical Challenge

During the hardare assessment, I identified an architecture compatibility issue between the Apple M2 Pro processor and the intended x64 Windows Server operating system.

Running the selected Windows Server installation on the MacBook would require processor emulation rather than native virtualization, potentially introducing performance limitations and additional configuration complexity.


### Alternative Hardware Assessment

An existing HP laptop was evaluated as an alternative virtualization host.

| Component | Specification |
|---|---|
| Host | HP laptop |
| Processor | Intel Core i3-1125G4 |
| Architecture | x64 |
| Physical Cores | 4 |
| Logical Processors | 8 |
| Memory | 8 GB |
| Storage | 256 GB Samsung NVMe SSD |
| Available Storage | 147 GB |
| Operating System | Windows 11 Home 25H2 |
| Hardware Virtualization | Enabled |


### Technical Decision

The HP laptop was selected as the Virtualization host because its x64 processor supports native virtualization of the intended Windows Server operating system.

Although the HP laptop has less physical memory than the MacBook Pro, its processor architecture eliminates the need for x64 processor emulation.


### Virtualization Software Selection

Windows 11 Home does not include the full Microsoft Hyper-V virtualization platform.

Oracle VirtualBox was selected as an alternative that supports the required virtual machine configuration without requiring an operating system upgrade or additional software purchases.


### Planned Virtual Machine Configuration

| Component | Configuration |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| Virtual CPUs | 2 |
| Virtual Memory | 4 GB |
| Virtual Storage | 80 GB |
| Disk Format | VDI |
| Storage Allocation | Dynamically allocated |
| Planned Server Roles | AD DS and DNS |


### Project Impact

The change in host hardware represents a deviation from the original implementation plan.

However, the project's goals, objectives, functional requirements, and intended deliverables remain unchanged.

The hardware selection maintains the zero-dollar additional implementation budget.


### Risks and Mitigation

| Risk | Mitigation |
|---|---|
| Limited physical memory | Allocated 4 GB to the virtual machine and monitor host performance. |
| Limited storage capacity | Use a dynamically allocated virtual disk and monitor available storage. |
| Processor resource limitations | Initially allocate two virtual CPUs. |
| Exposure of sensitive information | Use fictional employee information and exclude credentials from version control. |


### Validation Status

- Host processor compatibility: Confirmed
- Hardware virtualization: Confirmed
- Available storage: Confirmed
- Virtualization software installation: Pending
- Windows Server installation: Pending
- Virtual machine performance: Pending


### Additional Implementation Cost

$0 to date.


### Next Steps

- Establish repository exclusion rules.
- Install Oracle VirtualBox.
- Obtain Windows Server evaluation installation media.
- Create and configure the virtual machine.
- Validate the Windows Server installation.


---


## November 26, 2026

**SDLC Phase:** Development - Infrastructure Setup


### Activities Completed

- Installed and validated Oracle VirtualBox.
- Downloaded Windows Server 2022 Evaluation installation media.
- Created the DC01 virtual machine.
- Configured virtual hardware.
- Validated dynamic virtual disk allocation using VBoxManage.
- Identified host memory constraints.
- Performed host resource optimization.
- Revised virtual machine memory allocation.
- Successfully booted the Windows Server installation media.
- Installed Windows Server 2022 Standard Evaluation with Desktop Experience.
- Configured the built-in Administrator account.
- Successfully logged into Windows Server.
- Captured post-installation host performance measurements.
- Reviewed initial Server Manager service alerts.


### Installed Software

| Component | Configuration |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Version | 7.2.22 |
| Revision | r175245 |
| GUI Framework | Qt 6.8.0 |
| Host Operating System | Windows 11 Home 25H2 |


### Configuration Management Decision

The Windows 11 26H2 feature upgrade was deferred until after project completion to maintain a consistent host operating system configuration throughout implementation and testing.

Routine security updates will continue to be applied.

This decision reduces the potential for unexpected virtualization, networking, and driver compatibility issues during the project.


### Windows Server Installation Media

Windows Server 2022 Evaluation installation media was downloaded from the Microsoft Evaluation Center.

| Property | Value |
|---|---|
| Filename | SERVER_EVAL_x64FRE_en-us.iso |
| File Size | 4.69 GB as reported by Windows |
| File Size in Bytes | 5,044,094,976 |
| Architecture | x64 |
| Language | English (United States) |
| Source | Microsoft Evaluation Center |
| Additional Cost | $0 |

The installation media was initially stored in a OneDrive-managed directory.

To reduce potential synchronization and file availability issues during installation, the ISO was relocated to a local directory outside OneDrive.


### Virtual Machine Provisioning

A virtual machine named DC01 was created using Oracle VitualBox.

| Component | Initial Configuration |
|---|---|
| Virtual Machine Name | DC01 |
| Guest Operating System | Windows Server 2022 (64-bit) |
| Installation Method | Manual |
| Virtual CPUs | 2 |
| Virtual Memory | 4096 MB |
| Virtual Disk capacity | 80 GB |
| Disk Format | VDI |
| Storage Controller | SATA |
| Network Adapter | Intel PRO/1000 MT Desktop |
| Network Mode | NAT |
| EFI | Disabled |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| Shared Folders | None|

The virtual machine name follows a conventional infrastructure naming approach, with DC representing the Domain Controller and 01 identifying the first server of this type.

The virtual machine name does not automatically configure the guest operating system hostname.


### Command-Line Storage Validation

The VirtualBox command-line administration utility, VBoxManage, was used through Windows PowerShell to validate the virtual storage configuration.

The following command listed registered virtual hard disks:

```powershell
& "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe" list hdds
```

A detailed inspection was performed using the showmediuminfo command:

```powershell
& "C:\Program Files\Oracle\VirtualBox\VBoxManage.exe" showmediuminfo disk <disk-uuid>
```

The disk UUID placeholder represents the actual disk identifier obtained from the initial command output.


### Storage Validation Results

| Property | Result |
|---|---|
| Storage Format | VDI |
| Format Variant | Dynamic Default |
| Virtual Capacity | 81920 MB |
| Initial Size on Disk | 2 MB |
| Disk Type | Normal (Base) |
| Allocation Block Size | 1 MB |
| Attached Virtual Machine | DC01 |

The results confirmed that the virtual disk was dynamically allocated and did not immediately consume its entire configured capacity.

The disk will expand as additional data is written to the guest operating system, up to its configured capacity.


### Technical Challenges: Host  Memory Utilization

During virtual machine preparation, elevated physical memory utilization was identified on the Windows 11 host.

Initial Task Manager measurements indicated approximately 81% memory utilization while the virtual machine remained powered off.

This introduced a potential resource constraint because the virtual machine was originally configured to use 4096 MB of physical memory.

A detailed memory assessment was performed before attempting to start the virtual machine.


### Host Memory Hardware Assessment

| Property | Result |
|---|---|
| Installed Physical Memory | 8 GB |
| Usable Physical Memory | Approximately 7.7 GB |
| Memory Speed | 3200 MT/s |
| Memory Form Factor | SODIMM |
| Memory Slots Used | 1 of 2 |
| Hardware Reserved Memory | 358 MB |

The host's physical memory was identified as the primary resource constraint.

Additional memory purchases were considered but deferred until the existing hardware could be evaluated under actual virtual workloads.


### Troubleshooting and Corrective Actions

The following corrective actions were performed:

1. Reviewed running processes using Windows Task Manager.
2. Closed unnecessary user applications.
3. Restarted the host operating system.
4. Reviewed detailed physical memory statistics.
5. Identified unnecessary enabled startup applications.
6. Disabled selected nonessential startup applications.
7. Restarted the host operating system.
8. Reassessed physical memory availability.

The following startup applications were disabled:

- HP System Tray
- Microsoft Teams
- Mobile devices
- msedge
- ms-teams
- OneDrive

Essential Windows security services and hardware-related startup components were retained.


### Memory Optimization Results

| Metric | Before Optimization | After Optimization |
|---|---|---|
| Installed Memory | 8 GB | 8 GB |
| Memory in Use | 5.9 GB | 4.5 GB |
| Available Memory | 1.7 GB | 3.1 GB |
| Compressed Memory | 329 MB | 53.7 MB |
| Committed Memory | 6.5 GB | 4.6 GB |
| Cached Memory | 1.5 GB | 2.2 GB |
| Paged Pool | 346 MB | 262 MB |
| Non-paged Pool | 690 MB | 650 MB |

Available physical memory increased by approximately 1.4 GB, representing an 82.4% increase compared to the detailed pre-optimization measurement.

The optimization improved resource availability without requiring additional hardware purchases.

However, available physical memory remained below the original virtual machine memory allocation.


### Configuration Change: Virtual Machine Memory

Following the host memory assessment, the virtual machine memory allocation was reduced from 4096 MB to 3072 MB.

| Component | Original Configuration | Revised Configuration |
|---|---|---|
| Virtual Memory | 4096 MB | 3072 MB |
| Virtual CPUs | 2 | 2 |
| Virtual Disk Capacity. | 80 GB | 80 GB |
| Storage Allocation | Dynamic | Dynamic |
| Network Mode | NAT | NAT |

The revised configuration reduced the planned guest memory allocation by 25%.

This adjustment was intended to reduce host memory pressure while retaining sufficient guest memory to attempt the Windows Server Desktop Experience installation.

Changing the configured memory allocation while the virtual machine was powered off did not directly reduce current host memory consumption.


### Pre-Startup Memory Reassessment

Additional host memory assessments were performed because available physical memory fluctuated during normal Windows operation.

| Assessment | Memory in Use | Available Memory |
|---|---|---|
| Detailed Pre-Optimization Baseline | 5.9 GB | 1.7 GB |
| Post-Optimization Assessment | 4.5 GB | 3.1 GB |
| Subsequent Assessment | 5.0 GB | 2.5 GB |
| Final Pre-Startup Assessment | 4.5 GB | 3.2 GB |

A controlled virtual machine startup test was selected after the final assessment indicated approximately 3.2 GB of available physical memory.


### Controlled Virtual Machine Startup

DC01 was started using the revised virtual hardware configuration.

The virtual machine successfully booted from the Windows Server installation media and displayed the operating system setup interface.

Host resource utilization was monitored using Windows Task Manager.

| Metric Before Startup | Initial VM Boot |
|---|---|---|
| CPU Utilization | 1% | 5% |
| Memory Utilization | 58% | 87% |
| Memory in Use | 4.5 GB | 6.7 GB |
| Available Memory | 3.2 GB | 1018 MB |
| Compressed Memory | 55.9 MB | 88.9 MB |
| Committed Memory | 4.5 GB | 8.2 GB |
| Disk Utilization | 1% | 3% |

The successful startup demonstrated that the existing host could launch the virtual machine using the revised configuration.

However, sustained guest performance remained unverified.


### Windows Server Installation

Windows Server was installed manually using the following configuration:

| Property | Selection |
|---|---|
| Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| Architecture | x64 |
| Language | English (United States) |
| Time and Currency Format | English (United States) |
| Keyboard Layout | US |
| Installation Method | Clean installation |
| Installation Destination | Drive 0 |
| Virtual Disk Capacity | 80 GB |

Desktop Experience was selected to support both graphical and commend-line server administration.

The Standard edition provides the functionality required for the planned Active Directory and DNS services without requiring Datacenter-specific capabilities.

Windows Server Setup automatically created the necessary partitions on the virtual disk.


### Installation Interruption

The installation was left unattended for a period of time.

Upon returning to the host computer, DC01 was observed in a powered-off state.

The cause of this interruption was not established.

DC01 was subsequently started without initiating another operating system installation.

Windows Server successfully reached the Customize Settings interface, indicating that installation had progressed to the final configuration stage.


### Post-Installation Performance Assessment

Host resource utilization was measured after Windows Server installation and the initial Administrator login.

| Metric | Initial VM Boot | Post-Installation |
|---|---|---|
| CPU Utilization | 5% | 4% |
| Memory Utilization | 87% | 87% |
| Memory in Use | 6.7 GB | 6.7 GB |
| Available Memory | 1018 MB | 993 MB |
| Compressed Memory | 88.9 MB | 1.3 GB |
| Committed Memory | 8.2 GB | 8.1 GB |
| Disk Utilization | 3% | 0% |

The results demonstrated that the existing HP laptop could operate the installed Windows Server environment using 3072 MB of allocated guest memory.

However, the increase in compressed memory indicated continued host memory pressure.

Additional performance validation will be required after Active Directory Domain Services and DNS are installed.


### Initial Server Service Health Assessment

Server Manager displayed two service alerts following the initial Administrator login.

| Service | Service Name | Status | Startup Type |
|---|---|---|---|
| Clipboard User Service | cbdhsvc_141197 | Stopped | Automatic (Delayed Start) |
| Microsoft Edge Update Service | edgeupdate | Stopped | Automatic |

Neither service is directly required for the planned Active Directory Domain Services or PowerShell automation functionality.

The stopped service states were reviewed, and no immediate configuration changes were made.

Operating system and browser update functionality will be reviewed separately.


### Evidence Collection Limitation

The following planned screenshots were not captured because the installation was left unattended:

- 18-windows-server-installation-progress.png
- 19-host-memory-during-installation.png

The original screenshot numbering was retained to preserve documentation consistency.

The successful installation was subsequently documented through the first Administrator login, Sever Manager accessibility, and post-installation performance measurements.

No installation evidence was recreated or fabricated.


### Project Impact

The reduction in virtual machine memory represents a deviation from the original technical configuration.

The project scope, functional requirements, business objectives, acceptance criteria, and intended deliverables remain unchanged.

No additional hardware or software purchases were required.



### Validation status

| Validation Activity | Status|
|---|---|
| VirtualBox installation | Passed |
| Windows Server ISO Download | Completed |
| Virtual Machine Creation | Passed |
| Virtual CPU Configuration | Passed |
| Dynamic Storage Allocation | Passed |
| Virtual Disk Capacity | Passed |
| Host Memory Optimization | Improved |
| Revised Memory Configuration | Passed |
| Controlled Virtual Machine Startup | Passed |
| Windows Server Installation | Passed |
| Administrator Login | Passed |
| Server Manager Accessibility | Passed |
| Initial Service Alert Assessment | Completed |
| Sustained Guest Performance | Pending |
| Active Directory Configuration | Pending |


### Additional Implementation Cost

$0 to date.


---


## November 27, 2026

**SDLC Phase:** Development — Infrastructure Validation

### Activities Completed

- Investigated VirtualBox mouse capture behavior.
- Reviewed critical Windows system events.
- Identified an improper shutdown procedure.
- Established appropriate virtual machine shutdown procedures.
- Validated the installed operating system using PowerShell.
- Reviewed remaining infrastructure risks.

### Technical Challenge: Virtual Machine Mouse Capture

During Windows Server administration, the mouse pointer did not consistently respond within the virtual machine display.

VirtualBox mouse capture behavior was investigated using the configured Host Key and mouse capture notification.

The configured Host Key was Right Ctrl.

The mouse capture notification confirmed that VirtualBox was attempting to capture keyboard and mouse input for the guest operating system.

No additional guest software or virtual hardware changes were performed as part of this investigation.

The underlying cause and permanent resolution of the mouse behavior were not independently established.

### Critical System Event Assessment

Server Manager reported two critical system events.

| Property | Event 1 | Event 2 |
|---|---|---|
| Event ID | 41 | 41 |
| Severity | Critical | Critical |
| Source | Microsoft-Windows-Kernel-Power | Microsoft-Windows-Kernel-Power |
| Event Log | System | System |
| Recorded Date | November 26, 2026 | November 27, 2026 |
| Recorded Time | 9:01:11 PM | 12:17:32 AM |

Kernel-Power Event ID 41 indicates that Windows detected a previous shutdown that did not complete normally.

The first event may be associated with the interruption observed during installation. However, its root cause was not established.

A manual shutdown performed while attempting to clear Server Manager alerts provided a plausible explanation for the second event.

Neither event was conclusively attributed to insufficient memory, hardware failure, or an operating system defect.

Historical event records were retained for troubleshooting and documentation purposes.


Supporting evidence was captured on November 27, 2026, at 12:14 PM and retained as 24-kernel-power-event-assessment.png.

This evidence confirms two historical Kernel-Power Event ID entries and an Event ID 6008 entry.

These records were retained to support incident investigation and future troubleshooting.

No additional unexpected shutdown was intentionally initiated to reproduce the events.


### Corrective Procedure: Virtual Machine Shutdown

Appropriate virtual machine shutdown procedures were established to reduce the risk of future unexpected shutdown events.

| Shutdown Method | Intended Use |
|---|---|
| Windows Start Menu Shutdown | Preferred routine shutdown |
| Windows Start Menu Restart | Preferred routine restart |
| VirtualBox ACPI Shutdown | Graceful shutdown request |
| VirtualBox Save State | Temporary suspension |
| VirtualBox Power Off | Emergency use only |
| VirtualBox Reset | Emergency use only |

Routine server administration will use graceful operating system shutdown and restart procedures.

Historical critical events will not be cleared solely to remove Server Manager warning indicators.

### Command-Line Operating System Validation

Windows PowerShell was launched with administrative privileges inside the Windows Server virtual machine.

The following read-only command was executed to validate the installed operating system and virtual hardware:

```powershell
Get-ComputerInfo | Select-Object CsName,
WindowsProductName, WindowsEditionId,
WindowsInstallationType, WindowsVersion,
OsBuildNumber, OsArchitecture,
CsNumberOfLogicalProcessors, CsTotalPhysicalMemory
```

The Get-ComputerInfo cmdlet retrieved system information, while Select-Object restricted the output to the properties required for validation.

### Operating System Validation Results

| Property | Actual Result |
|---|---|
| Computer Name | WIN-4K3OIVN2H6O |
| Windows Product Name | Windows Server 2022 Standard Evaluation |
| Windows Edition ID | ServerStandardEval |
| Windows Installation Type | Server |
| Windows Version | 2009 |
| OS Build Number | 20348 |
| OS Architecture | 64-bit |
| Logical Processors | 2 |
| Total Physical Memory | 3220754432 bytes |

The operating system build and product information confirmed that Windows Server 2022 Standard Evaluation was installed.

The installation type and successful graphical desktop login confirmed that the Desktop Experience environment was available.

The reported Windows version value of 2009 is an internal version identifier and does not represent the operating system release year.

The reported physical memory was approximately 3 GiB, confirming that the guest operating system recognized the revised virtual memory allocation.

The operating system retained its automatically generated hostname. Renaming the operating system to DC01 remains a pending configuration activity.

### Current Infrastructure Configuration

| Component | Actual Configuration |
|---|---|
| Physical Host | HP laptop |
| Host Operating System | Windows 11 Home 25H2 |
| Host Processor | Intel Core i3-1125G4 |
| Host Physical Memory | 8 GB DDR4 |
| Hypervisor | Oracle VirtualBox 7.2.22 |
| Virtual Machine Name | DC01 |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| Virtual CPUs | 2 |
| Virtual Memory | 3072 MB |
| Virtual Disk Capacity | 80 GB |
| Disk Format | VDI |
| Storage Allocation | Dynamic |
| Current Network Mode | NAT |
| Planned Server Roles | AD DS and DNS |

### Implementation Deviations

| Component | Original Plan | Actual Configuration | Justification |
|---|---|---|---|
| Virtualization Host | Apple MacBook Pro | HP laptop | Native x64 virtualization |
| Virtual Machine Memory | 4096 MB | 3072 MB | Reduce host memory pressure |

These changes affected the technical implementation environment but did not expand or reduce the project's functional scope.



### Host Power Management Assessment

Following the identification of unexpected shutdown events, I evaluated the host operating system's power management configuration to identify potential sources of virtual machine interruption.

PowerShell diagnostics confirmed that the HP laptop supported Modern Standby (S0 Low Power Idle).

The host was configured to enter sleep after 10 minutes of inactivity while connected to AC power.

### Power Management Configuration Changes

| Configuration | Previous Setting | Revised Setting |
|---|---|---|
| AC Power Mode | Best Power Efficiency | Balanced |
| AC Sleep Timeout | 10 minutes | Never |
| AC Display Timeout | 10 minutes | 10 minutes |
| Battery Sleep Timeout | 3 minutes | 3 minutes |
| Battery Display Timeout | 3 minutes | 3 minutes |

The revised configuration was validated using the Windows powercfg command-line utility.

Battery power settings were retained to preserve normal laptop functionality when disconnected from AC power.

### Infrastructure Stability Testing

A controlled observation test was conducted to evaluate Windows Server availability and responsiveness following the host power management configuration changes.

The minimum observation period was established at 30 minutes.

| Measurement | Result |
|---|---|
| Test Date | November 27, 2026 |
| Guest Test Start Time | 11:38:52 AM |
| Guest Test End Time | 12:16:43 PM |
| Observation Duration | 37 minutes, 51 seconds |
| Initial Server Boot Time | 8:54:47 AM |
| Final Server Boot Time | 8:54:47 AM |
| Initial Reported Uptime | 2 hours, 44 minutes, 5 seconds |
| Final Reported Uptime | 3 hours, 21 minutes, 56 seconds |


### Stability Validation Results

| Validation Criteria | Result |
|---|---|
| Minimum Observation Period | Passed |
| Unchanged Server Boot Time | Passed |
| Windows Server Responsiveness | Passed |
| PowerShell Functionality | Passed |
| No New Guest Kernel-Power Event ID 41 | Passed |
| No New Guest Unexpected Shutdown Event ID 6008 | Passed |
| Host Modern Standby Prevention | Not Achieved |
| Uninterrupted Virtual Machine Operation | Not Confirmed |

Windows Server event logs were queried using PowerShell to identify unexpected shutdown events recorded after the test began. No matching events were returned.

A subsequent review of the host operating system's event logs identified continued Modern Standby activity despite the revised sleep configuration.

The most recent recorded Modern Standby session lasted 20 minutes and 38 seconds.

The host and guest displayed different system times. Therefore, the precise correlation between the host standby events and the guest observation period was not independently verified.

### Scope Management and Risk Acceptance

Further investigation into host power management behavior was deferred because it was not directly required to satisfy the project's functional requirements.

Despite the remaining infrastructure limitations, Windows Server remained accessible, retained its original boot time throughout the observation period, and successfully executed administrative PowerShell commands.

The infrastructure was accepted as operational and suitable for continued project development.

Additional infrastructure troubleshooting will be performed if identified limitations interfere with Active Directory deployment, automation development, or functional testing.

This decision prevents unnecessary scope expansion while maintaining documentation of known technical risks.

**Infrastructure Status:** Operational - Accepted for Continued Development.


### Remaining Risks

| Risk | Mitigation |
|---|---|
| Limited host physical memory | Monitor host and guest performance during server role deployment and automation testing. |
| Increased memory compression | Assess responsiveness and resource utilization under representative workloads. |
| Unexpected virtual machine shutdown | Use graceful shutdown procedures and review host power settings. |
| Unresolved cause of initial shutdown | Monitor for recurring unexpected shutdown events. |
| Mouse capture behavior | Monitor recurrence and evaluate Guest Additions if necessary. |
| Temporary NAT networking | Establish and validate the intended lab network before Active Directory deployment. |
| Credential exposure | Exclude passwords and sensitive information from version control. |
| Continued host Modern Standby activity | Maintain AC power during testing and monitor for operational interruptions. |
| Unverified uninterrupted virtual machine availability | Monitor server responsiveness and validate functionality during representative project workloads. |


### Current Validation Status

| Validation Activity | Status |
|---|---|
| Virtualization Host Compatibility | Passed |
| VirtualBox Installation | Passed |
| Virtual Machine Provisioning | Passed |
| Dynamic Virtual Storage | Passed |
| Host Memory Optimization | Improved |
| Revised Virtual Hardware Configuration | Passed |
| Controlled Virtual Machine Startup | Passed |
| Windows Server Installation | Passed |
| Administrator Account Configuration | Passed |
| Initial Administrator Login | Passed |
| Server Manager Accessibility | Passed |
| Post-Installation Performance Assessment | Completed |
| Initial Service Alert Assessment | Completed |
| Critical System Event Assessment | Reviewed |
| Operating System Configuration Validation | Passed |
| Host Power Management Review | Completed |
| Host Power Management Optimization | Partially Resolved |
| Controlled Infrastructure Stability Test | Completed |
| Server Boot Time Validation | Passed |
| Guest Unexpected Shutdown Event Validation | Passed |
| Host Modern Standby Prevention | Not Achieved |
| Uninterrupted Virtual Machine Availability | Not Confirmed |
| Sustained Operational Performance | Pending Representative Workload Testing |
| Infrastructure Readiness | Accepted for Continued Development |
| Server Hostname Configuration | Pending |
| Lab Network Configuration | Pending |
| Active Directory Domain Services | Pending |
| DNS Configuration | Pending |
| Organizational Unit Configuration | Pending |
| PowerShell Automation Development | Pending |

### Additional Implementation Cost

$0 to date.

### Next Steps

- Configure the Windows Server hostname.
- Establish the lab network configuration.
- Configure static IP addressing.
- Deploy Active Directory Domain Services.
- Configure DNS services.
- Establish the organizational unit structure.


---


## November 28, 2026 — Desktop Infrastructure Transition

### Implementation Activities

- Transitioned project implementation to a newly available desktop computer.
- Performed command-line hardware and operating system assessments.
- Verified processor specifications and hardware virtualization availability.
- Validated physical memory capacity and configuration.
- Verified NVMe storage capacity and health.
- Established a separate repository directory for desktop infrastructure evidence.

### Implementation Deviation: Physical Virtualization Host

The original HP laptop demonstrated limited resource availability while operating the Windows Server virtual machine.

A desktop computer acquired as part of a separately planned personal hardware upgrade was selected for continued project implementation.

The transition provides increased processing capacity, physical memory, and storage availability while maintaining compatibility with the original project architecture.

### Hardware Configuration Comparison

| Component | Previous Host | New Host |
|---|---|---|
| System Model | HP Laptop | GamingPC |
| Processor | Intel Core i3-1125G4 | Intel Core Ultra 5 225F |
| Architecture | x64 | x64 |
| Physical Cores | 4 | 10 |
| Logical Processors | 8 | 10 |
| Physical Memory | 8 GB DDR4 | 16 GB DDR5 |
| Memory Speed | 3200 MT/s | 5600 MT/s |
| Memory Slots Used | 1 of 2 | 1 of 4 |
| Storage Capacity | 256 GB | 1 TB |
| Storage Technology | NVMe SSD | NVMe SSD |
| Operating System | Windows 11 Home | Windows 11 Home |
| Hardware Virtualization | Enabled | Enabled |

### Hardware Capacity Improvements

The transition provides the following hardware capacity improvements:

- 150% increase in physical processor core count.
- 100% increase in physical memory capacity.
- Approximately 291% increase in storage capacity.

These figures represent hardware capacity improvements rather than measured application or virtualization performance improvements.

### Initial Desktop Resource Assessment

| Metric | Observed Result |
|---|---|
| CPU Utilization | 4% |
| Physical Memory Installed | 16 GB |
| Physical Memory In Use | 6.8 GB |
| Available Physical Memory | 8.9 GB |
| Compressed Memory | 27.8 MB |
| Available Storage | Approximately 937 GB |
| Storage Health | Healthy |
| Hardware Virtualization | Enabled |

These measurements represent individual observations collected before virtual machine provisioning.

### Proposed Virtual Machine Configuration

| Component | Previous Configuration | Proposed Configuration |
|---|---|---|
| Virtual Machine Name | DC01 | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation | Windows Server 2022 Standard Evaluation |
| Virtual CPUs | 2 | 4 |
| Virtual Memory | 3072 MB | 6144 MB |
| Virtual Disk Capacity | 80 GB | 100 GB |
| Storage Allocation | Dynamic | Dynamic |
| Network Mode | Internal Network | Internal Network |
| Internal Network Name | CorpLab | CorpLab |
| Planned Static IPv4 Address | 192.168.50.10 | 192.168.50.10 |
| Planned Active Directory Domain | corp.example.test | corp.example.test |

The proposed configuration remains subject to implementation and operational validation.

### Project Budget Assessment

The desktop computer was acquired as part of a separately planned personal hardware upgrade and was not purchased specifically for the capstone project.

The newly available hardware will be utilized as an existing personal computing resource.

No additional hardware or software was purchased specifically to fulfill the capstone requirements.

Total direct additional project implementation cost remains $0.

### Project Scope Assessment

The physical host transition does not modify the original project objectives, functional requirements, nonfunctional requirements, or acceptance criteria.

Previously collected implementation evidence will be retained to preserve the project's development history.

### Supporting Evidence

- [Desktop Hardware Validation](../screenshots/02-desktop-infrastructure/01-desktop-hardware-validation.png)
- [Desktop CPU and Virtualization Validation](../screenshots/02-desktop-infrastructure/02-desktop-cpu-virtualization-validation.png)
- [Desktop Memory Validation](../screenshots/02-desktop-infrastructure/03-desktop-memory-validation.png)

### Current Validation Status

| Validation Activity | Status |
|---|---|
| Desktop Hardware Identification | Passed |
| Processor Specification Verification | Passed |
| Physical Memory Verification | Passed |
| Storage Capacity Verification | Passed |
| Storage Health Verification | Passed |
| Operating System Verification | Passed |
| Hardware Virtualization Availability | Passed |
| VirtualBox Installation | Pending |
| Virtual Machine Provisioning | Pending |
| Virtual Machine Operational Validation | Pending |

### Next Steps

- Update project requirements and configuration change history.
- Update the main repository README.
- Install Oracle VirtualBox.
- Obtain Windows Server 2022 installation media.
- Provision and configure the Windows Server virtual machine.
- Validate infrastructure functionality.
- Resume Active Directory deployment.


---


## November 28, 2026 — Desktop Infrastructure Deployment and Active Directory Implementation

### Implementation Objectives

- Deploy Windows Server 2022 on the desktop virtualization host.
- Implement the revised virtual machine resource configuration.
- Establish an isolated enterprise lab network.
- Deploy Active Directory Domain Services and DNS.
- Validate domain controller functionality.
- Establish departmental organizational units for employee lifecycle automation.

### Virtualization Platform Installation

Oracle VirtualBox was successfully installed on the desktop workstation.

The installation was verified using the VBoxManage command-line administration utility.

| Component | Verified Configuration |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Version | 7.2.22 |
| Revision | r175245 |
| Command-Line Administration | Operational |
| Installation Cost | $0 |

### Virtual Machine Provisioning

A new virtual machine named DC01 was provisioned using the revised hardware allocation established during the desktop infrastructure transition.

| Component | Implemented Configuration |
|---|---|
| Virtual Machine | DC01 |
| Virtual CPUs | 4 |
| Virtual Memory | 6144 MB |
| Virtual Disk Capacity | 100 GB |
| Virtual Disk Format | VDI |
| Storage Allocation | Dynamic |
| Initial Virtual Disk Usage | 2 MB |
| Storage Controller | SATA |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| EFI | Disabled |
| Shared Folders | None |

Virtual disk capacity, storage format, and dynamic allocation were verified using VBoxManage.

The revised virtual machine configuration was successfully implemented without requiring additional host resource optimization.

### Windows Server Deployment

Windows Server 2022 Standard Evaluation with Desktop Experience was successfully installed and validated.

| Component | Verified Result |
|---|---|
| Operating System | Windows Server 2022 Standard Evaluation |
| Edition Identifier | ServerStandardEval |
| Installation Type | Server |
| OS Build | 20348 |
| Architecture | 64-bit |
| Logical Processors | 4 |
| Physical Memory | 6 GB |
| Administrator Login | Successful |
| Server Manager | Operational |
| Windows PowerShell | Operational |

### Guest Integration

VirtualBox Guest Additions were installed to improve interaction between the physical host and virtual machine.

Host-to-guest clipboard sharing was enabled and successfully verified through direct operational testing.

Shared folders remained disabled.

This configuration facilitates PowerShell command execution and script development without requiring direct network connectivity between the physical host and guest operating system.

### Server Hostname Configuration

The automatically generated Windows Server hostname was changed to DC01 using PowerShell.

The server was restarted, and the hostname change was successfully validated.

### Isolated Network Implementation

The virtual machine network adapter was transitioned from temporary NAT networking to an isolated VirtualBox Internal Network.

| Component | Implemented Configuration |
|---|---|
| Network Mode | Internal Network |
| Network Name | CorpLab |
| Network Adapter | Intel PRO/1000 MT Desktop |
| Network Address | 192.168.50.0/24 |
| Static IPv4 Address | 192.168.50.10 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | None |
| Preferred DNS Server | 192.168.50.10 |
| IPv4 DHCP | Disabled |
| Promiscuous Mode | Deny |
| Virtual Cable | Connected |

The static IPv4 address and DNS client configuration were implemented using PowerShell.

Network configuration was validated using Windows networking administration commands.

The internal network configuration separates the lab environment from the physical network and external internet connectivity.

### Active Directory Domain Services Installation

The Active Directory Domain Services server role was installed using PowerShell.

Associated management tools were included to support both graphical and command-line administration.

| Component | Installation Result |
|---|---|
| Active Directory Domain Services | Installed |
| Active Directory PowerShell Module | Installed |
| AD DS Administration Tools | Installed |
| Installation Success | True |
| Restart Required for Role Installation | No |

### Active Directory Forest and Domain Deployment

DC01 was promoted to the first domain controller in a newly established Active Directory forest using PowerShell.

The deployment included installation and configuration of the DNS Server role.

| Component | Verified Configuration |
|---|---|
| Forest Root Domain | corp.example.test |
| NetBIOS Domain Name | CORP |
| Domain Controller | DC01 |
| Fully Qualified Domain Name | DC01.corp.example.test |
| Domain Controller IPv4 Address | 192.168.50.10 |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Global Catalog | Enabled |
| Read-Only Domain Controller | No |
| PDC Emulator | DC01.corp.example.test |
| Domain Distinguished Name | DC=corp,DC=example,DC=test |

Following promotion and restart, authentication using the CORP Administrator account was successful.

The Active Directory forest, domain, and domain controller configuration were verified using the Active Directory PowerShell module.

Recovery credentials were excluded from project documentation and repository evidence.

### DNS Server Implementation and Validation

The DNS Server role was successfully installed and configured during domain controller promotion.

| Validation Activity | Observed Result |
|---|---|
| DNS Server Role | Installed |
| DNS Service | Running |
| Service Startup Type | Automatic |
| Primary Domain Zone | corp.example.test |
| Domain Controller Zone | _msdcs.corp.example.test |
| Active Directory Integration | Enabled |
| Domain Controller Hostname Resolution | 192.168.50.10 |
| LDAP Service Discovery | Successful |
| LDAP Service Target | dc01.corp.example.test |
| LDAP Service Port | 389 |

DNS hostname resolution and LDAP service discovery were successfully validated using PowerShell.

### Domain Controller Health Assessment

Essential domain controller services were verified before organizational unit creation.

| Service | Status | Startup Type |
|---|---|---|
| Active Directory Domain Services | Running | Automatic |
| DNS Server | Running | Automatic |
| Netlogon | Running | Automatic |
| Kerberos Key Distribution Center | Running | Automatic |
| Active Directory Web Services | Running | Automatic |
| DFS Replication | Running | Automatic |

The SYSVOL and NETLOGON network shares were successfully verified.

Targeted domain controller diagnostics were performed using the native dcdiag utility.

| Diagnostic Test | Result |
|---|---|
| Connectivity | Passed |
| Advertising | Passed |
| Services | Passed |
| SysVolCheck | Passed |
| NetLogons | Passed |

No failures were observed during the targeted diagnostic assessment.

### Departmental Organizational Unit Implementation

Three departmental organizational units were created using PowerShell to support the fictional organization's employee account structure.

| Organizational Unit | Distinguished Name | Accidental Deletion Protection |
|---|---|---|
| IT | OU=IT,DC=corp,DC=example,DC=test | Enabled |
| HR | OU=HR,DC=corp,DC=example,DC=test | Enabled |
| Sales | OU=Sales,DC=corp,DC=example,DC=test | Enabled |

All three departmental organizational units were successfully verified using PowerShell and Active Directory Users and Computers.

The departmental distinguished names will be used by the onboarding automation to determine employee account placement.

### Infrastructure Acceptance Assessment

| Acceptance Activity | Result |
|---|---|
| Virtualization Platform Operational | Passed |
| Virtual Machine Configuration | Passed |
| Windows Server Installation | Passed |
| Guest Integration | Passed |
| Server Hostname Configuration | Passed |
| Isolated Network Configuration | Passed |
| Static IPv4 Configuration | Passed |
| Active Directory Deployment | Passed |
| DNS Functionality | Passed |
| Targeted Domain Controller Diagnostics | Passed |
| Departmental Organizational Unit Creation | Passed |
| PowerShell Administration | Passed |
| Graphical Active Directory Administration | Passed |

The infrastructure satisfies the targeted functional prerequisites for employee lifecycle automation development.

Long-term infrastructure stability has not been formally evaluated.

Employee account automation, processing time improvements, and account management accuracy remain pending implementation and testing.

### Technical Competencies Demonstrated

- Virtualization platform installation and administration.
- Virtual machine resource allocation.
- Dynamic virtual storage provisioning.
- Windows Server installation and configuration.
- PowerShell-based system administration.
- Isolated virtual network configuration.
- Static IPv4 and DNS client configuration.
- Active Directory forest and domain deployment.
- Domain controller promotion.
- DNS administration and service discovery.
- Domain controller diagnostic testing.
- Organizational unit administration.
- Technical documentation and configuration validation.

### Project Scope and Budget Assessment

The desktop infrastructure deployment maintained the original project objectives, functional requirements, nonfunctional requirements, and acceptance criteria.

No additional software licenses or project-specific hardware purchases were required.

Total direct additional project implementation cost remains $0.

### Supporting Evidence

Implementation evidence is maintained in the desktop infrastructure evidence directory.

[Desktop Infrastructure Evidence Index](../screenshots/02-desktop-infrastructure/README.md)

Screenshots 04 through 17 document the completed virtualization, operating system, networking, Active Directory, DNS, diagnostic, and organizational unit implementation activities.

### Implementation Status

Infrastructure deployment and targeted functional validation are complete.

The environment is ready for the development and evaluation of automated employee onboarding and offboarding workflows.

### Next Steps

- Complete infrastructure documentation updates.
- Establish the PowerShell development environment.
- Define the fictional employee dataset and CSV structure.
- Establish manual onboarding and offboarding baseline procedures.
- Develop employee onboarding automation.
- Develop employee offboarding automation.
- Implement input validation and error handling.
- Perform functional and performance testing.
- Evaluate results against project acceptance criteria.


---


## November 29, 2026 — Development Environment Configuration and Employee Dataset Preparation

### Implementation Objectives

- Establish a local PowerShell development environment.
- Configure Git version control and GitHub repository access.
- Establish an organized automation project directory structure.
- Develop fictional employee onboarding and offboarding datasets.
- Prepare equivalent datasets for manual and automated performance benchmarking.
- Establish error-handling test scenarios.
- Validate standard employee dataset integrity.

### Development Environment Configuration

Visual Studio Code was installed on the physical desktop to provide a dedicated development environment for PowerShell scripting and project documentation.

The Microsoft PowerShell extension was installed to support PowerShell development.

Git for Windows was installed and configured to support local version control and GitHub repository integration.

| Component | Configuration |
|---|---|
| Development Host | Windows 11 Home |
| Development Editor | Visual Studio Code |
| PowerShell Extension | Microsoft PowerShell 2025.4.0 |
| PowerShell Version | 5.1.26100.9818 |
| PowerShell Edition | Desktop |
| Git Version | 2.56.1.windows.1 |
| Default Git Branch | main |
| Git Authentication | Git Credential Manager |
| Git Transport | HTTPS |
| Target Server | DC01 |
| Target Domain | corp.example.test |

Windows PowerShell 5.1 was selected as the development compatibility target to align with the Windows Server 2022 environment.

### Local Repository Configuration

The existing GitHub repository was successfully cloned to the physical desktop.

Repository validation confirmed:

- Successful GitHub authentication and repository cloning.
- Correct remote repository configuration.
- Active main branch.
- Synchronization with origin/main at the time of cloning.
- Clean working tree before development activities.
- Availability of existing infrastructure documentation and screenshot evidence.

GitHub push functionality remains pending validation through the first local commit and push.

### Automation Project Directory Structure

The repository structure was expanded to support automation development and testing.

| Directory | Purpose |
|---|---|
| data/ | Fictional employee datasets |
| diagrams/ | Architecture and workflow diagrams |
| docs/ | Project requirements and implementation documentation |
| logs/ | Automation execution logs |
| screenshots/ | Implementation evidence |
| scripts/ | PowerShell automation source code |
| testing/ | Test cases, benchmark measurements, and validation results |

The directory structure separates source code, input data, documentation, execution evidence, and testing results to improve maintainability and reproducibility.

Empty directories will not appear in the remote GitHub repository until tracked files are added.

### Employee Dataset Development

Six CSV datasets were created to support employee lifecycle automation development and evaluation.

| Dataset | Records | Purpose |
|---|---:|---|
| employees-onboarding.csv | 9 | Automated onboarding |
| employees-offboarding.csv | 9 | Automated offboarding |
| employees-manual-baseline.csv | 9 | Manual onboarding benchmark |
| employees-manual-offboarding.csv | 9 | Manual offboarding benchmark |
| employees-onboarding-errors.csv | 5 | Onboarding error-handling validation |
| employees-offboarding-errors.csv | 5 | Offboarding error-handling validation |
| **Total** | **46** | **Employee lifecycle test requests** |

All employee information is fictional and intended exclusively for use within the isolated Active Directory lab.

### Employee Data Standards

The onboarding datasets contain the following attributes:

- EmployeeID
- FirstName
- LastName
- Username
- Department
- JobTitle

The offboarding datasets contain the following attributes:

- EmployeeID
- Username
- Reason

Employee identifiers and usernames are used together to support identity verification during offboarding.

Department values correspond to the IT, HR, and Sales organizational units established during Active Directory infrastructure implementation.

### Benchmarking Design

Separate employee datasets were established for manual and automated benchmarking to prevent account conflicts.

Both standard onboarding datasets contain nine employees with equivalent attribute requirements and departmental distributions.

| Benchmark Condition | Manual | Automated |
|---|---:|---:|
| Onboarding requests | 9 | 9 |
| Offboarding requests | 9 | 9 |
| IT employees | 3 | 3 |
| HR employees | 3 | 3 |
| Sales employees | 3 | 3 |
| Onboarding attributes | 6 | 6 |
| Offboarding attributes | 3 | 3 |

This approach establishes comparable input conditions for evaluating manual and automated employee lifecycle processing times.

The timing procedures and measurement boundaries will be established before benchmark execution.

### Dataset Integrity Validation

Windows PowerShell was used to import and validate the employee CSV datasets.

| Validation | Expected | Actual | Status |
|---|---:|---:|---|
| CSV datasets | 6 | 6 | Passed |
| Total request records | 46 | 46 | Passed |
| Standard employee records | 18 | 18 | Passed |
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

An initial automated offboarding validation identified one mismatched username. The discrepancy was corrected, and subsequent validation confirmed that all nine automated offboarding requests matched their corresponding onboarding records.

The intentionally invalid error-handling datasets were excluded from standard employee data integrity validation.

### Error-Handling Test Preparation

Onboarding error-handling scenarios include:

- Invalid departmental assignment.
- Missing username.
- Missing required employee attribute.
- Existing Active Directory account.
- Successful processing of a valid record following invalid requests.

Offboarding error-handling scenarios include:

- Nonexistent Active Directory account.
- Missing username.
- Employee identifier mismatch.
- Previously disabled account.
- Successful deactivation of a valid active account.

These scenarios will evaluate input validation, identity verification, duplicate account handling, and continued batch processing.

Actual error-handling functionality remains pending script development and execution.

### Security Considerations

- All employee information is fictional.
- No production employee information is used.
- Passwords are excluded from CSV datasets.
- Credentials must not be committed to version control.
- Offboarding automation will disable accounts rather than permanently delete them.
- All Active Directory account management testing will occur within the isolated lab environment.

### Technical Competencies Demonstrated

- Visual Studio Code environment configuration.
- PowerShell development environment configuration.
- Git installation and configuration.
- GitHub repository integration.
- Repository organization.
- Structured CSV data design.
- PowerShell object processing.
- Data filtering and integrity validation.
- Employee identity matching.
- Benchmarking dataset preparation.
- Error-handling test case design.
- Technical documentation.

### Project Budget Assessment

| Component | Additional Project Cost |
|---|---:|
| Visual Studio Code | $0.00 |
| Microsoft PowerShell Extension | $0.00 |
| Windows PowerShell | $0.00 |
| Git for Windows | $0.00 |
| Existing GitHub Repository | $0.00 |
| Employee Dataset Development | $0.00 |
| **Total Additional Project Cost** | **$0.00** |

The development environment and dataset preparation were completed without additional project expenditures.

### Supporting Evidence

- [Employee Dataset Inventory](../screenshots/03-automation-development/01-employee-dataset-inventory.png)
- [Employee Dataset Integrity Validation](../screenshots/03-automation-development/02-employee-dataset-integrity-validation.png)
- [Employee Dataset Documentation](../data/README.md)
- [Automation Development Evidence Index](../screenshots/03-automation-development/README.md)

### Implementation Status

| Milestone | Status |
|---|---|
| Development environment configuration | Complete |
| Local repository configuration | Complete |
| GitHub repository cloning | Passed |
| Repository directory structure | Complete |
| Employee dataset development | Complete |
| Standard employee dataset integrity validation | Passed |
| Error-handling dataset preparation | Complete |
| GitHub push validation | Pending |
| Manual onboarding benchmark | Pending |
| Manual offboarding benchmark | Pending |
| PowerShell automation development | Pending |
| Automation functional testing | Pending |
| Performance evaluation | Pending |

### Next Steps

- Complete the development environment documentation checkpoint.
- Commit and push the completed dataset development work.
- Establish manual benchmarking procedures and timing boundaries.
- Perform manual Active Directory employee onboarding.
- Validate manually created employee accounts.
- Perform manual employee offboarding.
- Record baseline processing times.
- Develop PowerShell onboarding and offboarding automation scripts.



---

## November 29, 2026 — Manual Employee Lifecycle Benchmarking

### Implementation Objectives

The objectives of this implementation milestone were to:

- Establish a measurable manual employee onboarding baseline.
- Establish a measurable manual employee offboarding baseline.
- Validate employee account configuration and organizational unit placement.
- Evaluate manual account administration accuracy.
- Establish quantitative performance targets for the PowerShell automation solution.
- Collect supporting technical evidence.

### 1. Benchmark Environment Validation

Before beginning manual benchmarking, the domain controller and required Active Directory services were validated.

| Component | Configuration |
|---|---|
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Active Directory Domain | corp.example.test |
| Administration Tool | Active Directory Users and Computers |
| Verification Tool | Windows PowerShell |
| Organizational Units | IT, HR, Sales |
| Timing Method | Manual stopwatch |
| Employee Population | EMP010–EMP018 |

Active Directory Domain Services, DNS, and Active Directory Web Services were confirmed operational.

The manual benchmark population was separated from the automated testing population to prevent account conflicts and preserve testing evidence.

### 2. Manual Benchmark Methodology

Both manual benchmarks measured elapsed processing time from the beginning of employee request processing through final account verification.

Measured activities included:

- Reviewing employee requests.
- Creating or locating employee accounts.
- Configuring required account attributes.
- Verifying employee identities.
- Assigning appropriate organizational units.
- Configuring account status.
- Correcting errors identified during processing.
- Performing final account verification.

Infrastructure startup, administrator authentication, administrative tool preparation, dataset preparation, screenshot collection, and documentation were excluded from the measured processing times.

A practice onboarding operation was performed before formal benchmarking. The practice account was removed before the timed benchmark began.

### 3. Manual Employee Onboarding

Nine fictional employee accounts were manually created using Active Directory Users and Computers.

Each employee account required configuration of:

- First name and last name.
- Display name.
- Employee ID.
- Account username.
- User Principal Name.
- Department.
- Job title.
- Departmental organizational unit.
- Enabled account status.
- Password change requirement at next logon.

PowerShell was used to retrieve employee account attributes for final verification.

#### Onboarding Results

| Metric | Result |
|---|---:|
| Requested Employee Accounts | 9 |
| Successfully Created Accounts | 9 |
| IT Employee Accounts | 3 |
| HR Employee Accounts | 3 |
| Sales Employee Accounts | 3 |
| Total Processing Time | 19m 08s |
| Total Processing Time (Seconds) | 1,148 |
| Average Time per Employee (Seconds) | 127.56 |
| Account Creation Success Rate | 100% |
| Identified Post-Benchmark Discrepancies | 1 |
| Original Dataset Record Accuracy | 88.89% |

All nine employee accounts were successfully created.

### 4. Post-Benchmark Data Discrepancy

Following the timed onboarding benchmark, a spelling discrepancy was identified for employee EMP014.

| Attribute | Original Dataset | Created Account |
|---|---|---|
| Employee ID | EMP014 | EMP014 |
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |
| Department | HR | HR |
| Job Title | Recruiter | Recruiter |

The following datasets were revised to match the existing Active Directory account:

- `data/employees-manual-baseline.csv`
- `data/employees-manual-offboarding.csv`

The revised EMP014 record was verified for consistency across both CSV files.

The correction did not change the employee population, employee identifier, departmental distribution, dataset schema, or automated testing datasets.

Because the discrepancy was identified after the timed benchmark, the original processing time was retained.

The additional correction time was not measured.

Although the account creation success rate was 100%, the original record-level accuracy was 88.89%, based on the one identified discrepancy among nine employee records and the reported verification results.

This observation demonstrated a potential limitation of manual employee account administration and reinforced the importance of automated input processing and attribute verification.

### 5. Manual Employee Offboarding

Before offboarding, all nine manually created employee accounts were verified to exist and be enabled.

The manual offboarding procedure required the administrator to:

1. Locate the employee account within its departmental organizational unit.
2. Verify the account username.
3. Verify the employee ID.
4. Disable the employee account.
5. Acknowledge the administrative confirmation.
6. Verify the resulting account status.

The revised manual offboarding dataset was used for employee identity verification.

Accounts were disabled rather than deleted to preserve employee account information and testing evidence.

No organizational unit assignments, passwords, or group memberships were intentionally modified during offboarding.

#### Offboarding Results

| Metric | Result |
|---|---:|
| Requested Offboarding Operations | 9 |
| Successfully Disabled Accounts | 9 |
| Employee Accounts Retained | 9 |
| Total Processing Time | 4m 18s |
| Total Processing Time (Seconds) | 258 |
| Average Time per Employee (Seconds) | 28.67 |
| Offboarding Success Rate | 100% |
| Reported Discrepancies | 0 |

All nine employee accounts were reported successfully disabled and retained within their original departmental organizational units.

### 6. Consolidated Manual Performance Baseline

| Performance Metric | Onboarding | Offboarding | Combined |
|---|---:|---:|---:|
| Requested Operations | 9 | 9 | 18 |
| Successful Operations | 9 | 9 | 18 |
| Processing Time (MM:SS) | 19:08 | 04:18 | 23:26 |
| Processing Time (Seconds) | 1,148 | 258 | 1,406 |
| Average Time per Operation (Seconds) | 127.56 | 28.67 | 78.11 |
| Operation Success Rate | 100% | 100% | 100% |
| Identified Discrepancies | 1 | 0 | 1 |

The manual employee lifecycle benchmark established a combined processing baseline of 1,406 seconds across 18 account operations.

Successful account operations are distinguished from complete employee record accuracy.

### 7. Automation Performance Targets

The established manual processing times were used to calculate the maximum automated processing times required to achieve the project's minimum 50% processing time reduction objective.

| Process | Manual Baseline (Seconds) | Maximum Automated Time (Seconds) |
|---|---:|---:|
| Employee Onboarding | 1,148 | 574 |
| Employee Offboarding | 258 | 129 |
| Combined Employee Lifecycle | 1,406 | 703 |

The automated benchmarks must include equivalent account processing and final verification activities.

The project retains its objective of achieving 100% accuracy for valid automated employee onboarding and offboarding requests.

Automated processing times and accuracy results remain pending script development and functional testing.

### 8. Benchmark Limitations

The following limitations were identified:

- Each manual benchmark consisted of one measured execution.
- Processing times were recorded using a manual stopwatch.
- Results reflect one administrator operating within a controlled laboratory environment.
- All employee records were fictional.
- A post-benchmark onboarding discrepancy required a dataset revision.
- The additional correction time was excluded from the original onboarding measurement.
- The results are not statistically representative of all enterprise Active Directory environments.

These limitations will be considered during comparative performance evaluation.

### 9. Technical Competencies Demonstrated

This implementation milestone demonstrated the following competencies:

- Active Directory user account administration.
- Organizational unit management.
- Employee account provisioning.
- Employee account deactivation.
- Identity and account attribute verification.
- Password change requirement configuration.
- PowerShell-based Active Directory queries.
- CSV dataset maintenance.
- Data integrity assessment.
- Performance benchmarking.
- Quantitative performance analysis.
- Technical documentation and evidence collection.

### 10. Project Budget Assessment

| Cost Category | Additional Project Cost |
|---|---:|
| Active Directory Administration Tools | $0.00 |
| Benchmarking Tools | $0.00 |
| Employee Test Datasets | $0.00 |
| Documentation and Evidence Collection | $0.00 |
| Total Additional Milestone Cost | $0.00 |
| Cumulative Direct Project Cost | $0.00 |

The manual benchmarking milestone was completed using existing laboratory infrastructure and available administrative tools.

No additional project expenses were incurred.

### 11. Supporting Evidence

Ten screenshots were collected to document manual onboarding, account attribute verification, pre-offboarding account status, and final disabled account status.

| Evidence | Description |
|---|---|
| [01 - Manual Onboarding IT](../screenshots/04-manual-baseline/01-manual-onboarding-it.png) | IT employee account creation |
| [02 - Manual Onboarding HR](../screenshots/04-manual-baseline/02-manual-onboarding-hr.png) | HR employee account creation |
| [03 - Manual Onboarding Sales](../screenshots/04-manual-baseline/03-manual-onboarding-sales.png) | Sales employee account creation |
| [04 - Onboarding Verification Part 1](../screenshots/04-manual-baseline/04-manual-onboarding-verification-part1.png) | Employee account attribute verification |
| [05 - Onboarding Verification Part 2](../screenshots/04-manual-baseline/05-manual-onboarding-verification-part2.png) | Continued employee account attribute verification |
| [06 - Offboarding Pre-Validation](../screenshots/04-manual-baseline/06-manual-offboarding-pre-validation.png) | Enabled account status before offboarding |
| [07 - Manual Offboarding IT](../screenshots/04-manual-baseline/07-manual-offboarding-it.png) | Disabled IT employee accounts |
| [08 - Manual Offboarding HR](../screenshots/04-manual-baseline/08-manual-offboarding-hr.png) | Disabled HR employee accounts |
| [09 - Manual Offboarding Sales](../screenshots/04-manual-baseline/09-manual-offboarding-sales.png) | Disabled Sales employee accounts |
| [10 - Offboarding Verification](../screenshots/04-manual-baseline/10-manual-offboarding-verification.png) | Final disabled account status verification |

#### Related Documentation

- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Manual Benchmark Evidence Index](../screenshots/04-manual-baseline/README.md)
- [Employee Dataset Documentation](../data/README.md)
- [Manual Onboarding Dataset](../data/employees-manual-baseline.csv)
- [Manual Offboarding Dataset](../data/employees-manual-offboarding.csv)

### 12. Implementation Status

| Implementation Activity | Status |
|---|---|
| Active Directory Infrastructure | Complete |
| Development Environment Configuration | Complete |
| GitHub Repository Read Access | Validated |
| GitHub Repository Write Access | Validated |
| Employee Dataset Preparation | Complete |
| Initial Dataset Integrity Validation | Passed |
| Manual Onboarding Benchmark | Complete |
| Post-Benchmark Dataset Revision | Complete |
| Revised EMP014 Record Verification | Passed |
| Manual Offboarding Benchmark | Complete |
| Manual Performance Baseline | Established |
| Manual Benchmark Evidence Collection | Complete |
| PowerShell Onboarding Script Development | Pending |
| PowerShell Offboarding Script Development | Pending |
| Automated Functional Testing | Pending |
| Error-Handling Validation | Pending |
| Comparative Performance Evaluation | Pending |
| Final Project Acceptance | Pending |

### 13. Next Implementation Activities

The next implementation milestone will focus on developing the PowerShell employee lifecycle automation scripts.

Planned activities include:

1. Develop the employee onboarding PowerShell script.
2. Implement CSV input processing and required field validation.
3. Implement departmental organizational unit mapping.
4. Implement secure initial password handling.
5. Implement duplicate account detection.
6. Implement employee account creation and attribute verification.
7. Develop the employee offboarding PowerShell script.
8. Implement employee identity verification and account disabling.
9. Implement confirmation prompts, exception handling, and execution logging.
10. Conduct automated functional and performance testing.
11. Validate error-handling scenarios.
12. Compare automated results against the established manual performance baseline.

**Milestone Status:** Manual Benchmarking Complete

**Current Direct Project Cost:** $0.00

**Next Milestone:** PowerShell Employee Lifecycle Automation Development


---


## November 29, 2026 — Manual Employee Lifecycle Benchmarking

### Implementation Objectives

The objectives of this implementation milestone were to:

- Establish a measurable manual employee onboarding baseline.
- Establish a measurable manual employee offboarding baseline.
- Validate employee account configuration and organizational unit placement.
- Evaluate manual account administration accuracy.
- Establish quantitative performance targets for the PowerShell automation solution.
- Collect supporting technical evidence.

### 1. Benchmark Environment Validation

Before beginning manual benchmarking, the domain controller and required Active Directory services were validated.

| Component | Configuration |
|---|---|
| Domain Controller | DC01 |
| Operating System | Windows Server 2022 Standard Evaluation |
| Active Directory Domain | corp.example.test |
| Administration Tool | Active Directory Users and Computers |
| Verification Tool | Windows PowerShell |
| Organizational Units | IT, HR, Sales |
| Timing Method | Manual stopwatch |
| Employee Population | EMP010–EMP018 |

Active Directory Domain Services, DNS, and Active Directory Web Services were confirmed operational.

The manual benchmark population was separated from the automated testing population to prevent account conflicts and preserve testing evidence.

### 2. Manual Benchmark Methodology

Both manual benchmarks measured elapsed processing time from the beginning of employee request processing through final account verification.

Measured activities included:

- Reviewing employee requests.
- Creating or locating employee accounts.
- Configuring required account attributes.
- Verifying employee identities.
- Assigning appropriate organizational units.
- Configuring account status.
- Correcting errors identified during processing.
- Performing final account verification.

Infrastructure startup, administrator authentication, administrative tool preparation, dataset preparation, screenshot collection, and documentation were excluded from the measured processing times.

A practice onboarding operation was performed before formal benchmarking. The practice account was removed before the timed benchmark began.

### 3. Manual Employee Onboarding

Nine fictional employee accounts were manually created using Active Directory Users and Computers.

Each employee account required configuration of:

- First name and last name.
- Display name.
- Employee ID.
- Account username.
- User Principal Name.
- Department.
- Job title.
- Departmental organizational unit.
- Enabled account status.
- Password change requirement at next logon.

PowerShell was used to retrieve employee account attributes for final verification.

#### Onboarding Results

| Metric | Result |
|---|---:|
| Requested Employee Accounts | 9 |
| Successfully Created Accounts | 9 |
| IT Employee Accounts | 3 |
| HR Employee Accounts | 3 |
| Sales Employee Accounts | 3 |
| Total Processing Time | 19m 08s |
| Total Processing Time (Seconds) | 1,148 |
| Average Time per Employee (Seconds) | 127.56 |
| Account Creation Success Rate | 100% |
| Identified Post-Benchmark Discrepancies | 1 |
| Original Dataset Record Accuracy | 88.89% |

All nine employee accounts were successfully created.

### 4. Post-Benchmark Data Discrepancy

Following the timed onboarding benchmark, a spelling discrepancy was identified for employee EMP014.

| Attribute | Original Dataset | Created Account |
|---|---|---|
| Employee ID | EMP014 | EMP014 |
| Last Name | Phillips | Philips |
| Username | aphillips | aphilips |
| Department | HR | HR |
| Job Title | Recruiter | Recruiter |

The following datasets were revised to match the existing Active Directory account:

- `data/employees-manual-baseline.csv`
- `data/employees-manual-offboarding.csv`

The revised EMP014 record was verified for consistency across both CSV files.

The correction did not change the employee population, employee identifier, departmental distribution, dataset schema, or automated testing datasets.

Because the discrepancy was identified after the timed benchmark, the original processing time was retained.

The additional correction time was not measured.

Although the account creation success rate was 100%, the original record-level accuracy was 88.89%, based on the one identified discrepancy among nine employee records and the reported verification results.

This observation demonstrated a potential limitation of manual employee account administration and reinforced the importance of automated input processing and attribute verification.

### 5. Manual Employee Offboarding

Before offboarding, all nine manually created employee accounts were verified to exist and be enabled.

The manual offboarding procedure required the administrator to:

1. Locate the employee account within its departmental organizational unit.
2. Verify the account username.
3. Verify the employee ID.
4. Disable the employee account.
5. Acknowledge the administrative confirmation.
6. Verify the resulting account status.

The revised manual offboarding dataset was used for employee identity verification.

Accounts were disabled rather than deleted to preserve employee account information and testing evidence.

No organizational unit assignments, passwords, or group memberships were intentionally modified during offboarding.

#### Offboarding Results

| Metric | Result |
|---|---:|
| Requested Offboarding Operations | 9 |
| Successfully Disabled Accounts | 9 |
| Employee Accounts Retained | 9 |
| Total Processing Time | 4m 18s |
| Total Processing Time (Seconds) | 258 |
| Average Time per Employee (Seconds) | 28.67 |
| Offboarding Success Rate | 100% |
| Reported Discrepancies | 0 |

All nine employee accounts were reported successfully disabled and retained within their original departmental organizational units.

### 6. Consolidated Manual Performance Baseline

| Performance Metric | Onboarding | Offboarding | Combined |
|---|---:|---:|---:|
| Requested Operations | 9 | 9 | 18 |
| Successful Operations | 9 | 9 | 18 |
| Processing Time (MM:SS) | 19:08 | 04:18 | 23:26 |
| Processing Time (Seconds) | 1,148 | 258 | 1,406 |
| Average Time per Operation (Seconds) | 127.56 | 28.67 | 78.11 |
| Operation Success Rate | 100% | 100% | 100% |
| Identified Discrepancies | 1 | 0 | 1 |

The manual employee lifecycle benchmark established a combined processing baseline of 1,406 seconds across 18 account operations.

Successful account operations are distinguished from complete employee record accuracy.

### 7. Automation Performance Targets

The established manual processing times were used to calculate the maximum automated processing times required to achieve the project's minimum 50% processing time reduction objective.

| Process | Manual Baseline (Seconds) | Maximum Automated Time (Seconds) |
|---|---:|---:|
| Employee Onboarding | 1,148 | 574 |
| Employee Offboarding | 258 | 129 |
| Combined Employee Lifecycle | 1,406 | 703 |

The automated benchmarks must include equivalent account processing and final verification activities.

The project retains its objective of achieving 100% accuracy for valid automated employee onboarding and offboarding requests.

Automated processing times and accuracy results remain pending script development and functional testing.

### 8. Benchmark Limitations

The following limitations were identified:

- Each manual benchmark consisted of one measured execution.
- Processing times were recorded using a manual stopwatch.
- Results reflect one administrator operating within a controlled laboratory environment.
- All employee records were fictional.
- A post-benchmark onboarding discrepancy required a dataset revision.
- The additional correction time was excluded from the original onboarding measurement.
- The results are not statistically representative of all enterprise Active Directory environments.

These limitations will be considered during comparative performance evaluation.

### 9. Technical Competencies Demonstrated

This implementation milestone demonstrated the following competencies:

- Active Directory user account administration.
- Organizational unit management.
- Employee account provisioning.
- Employee account deactivation.
- Identity and account attribute verification.
- Password change requirement configuration.
- PowerShell-based Active Directory queries.
- CSV dataset maintenance.
- Data integrity assessment.
- Performance benchmarking.
- Quantitative performance analysis.
- Technical documentation and evidence collection.

### 10. Project Budget Assessment

| Cost Category | Additional Project Cost |
|---|---:|
| Active Directory Administration Tools | $0.00 |
| Benchmarking Tools | $0.00 |
| Employee Test Datasets | $0.00 |
| Documentation and Evidence Collection | $0.00 |
| Total Additional Milestone Cost | $0.00 |
| Cumulative Direct Project Cost | $0.00 |

The manual benchmarking milestone was completed using existing laboratory infrastructure and available administrative tools.

No additional project expenses were incurred.

### 11. Supporting Evidence

Ten screenshots were collected to document manual onboarding, account attribute verification, pre-offboarding account status, and final disabled account status.

| Evidence | Description |
|---|---|
| [01 - Manual Onboarding IT](../screenshots/04-manual-baseline/01-manual-onboarding-it.png) | IT employee account creation |
| [02 - Manual Onboarding HR](../screenshots/04-manual-baseline/02-manual-onboarding-hr.png) | HR employee account creation |
| [03 - Manual Onboarding Sales](../screenshots/04-manual-baseline/03-manual-onboarding-sales.png) | Sales employee account creation |
| [04 - Onboarding Verification Part 1](../screenshots/04-manual-baseline/04-manual-onboarding-verification-part1.png) | Employee account attribute verification |
| [05 - Onboarding Verification Part 2](../screenshots/04-manual-baseline/05-manual-onboarding-verification-part2.png) | Continued employee account attribute verification |
| [06 - Offboarding Pre-Validation](../screenshots/04-manual-baseline/06-manual-offboarding-pre-validation.png) | Enabled account status before offboarding |
| [07 - Manual Offboarding IT](../screenshots/04-manual-baseline/07-manual-offboarding-it.png) | Disabled IT employee accounts |
| [08 - Manual Offboarding HR](../screenshots/04-manual-baseline/08-manual-offboarding-hr.png) | Disabled HR employee accounts |
| [09 - Manual Offboarding Sales](../screenshots/04-manual-baseline/09-manual-offboarding-sales.png) | Disabled Sales employee accounts |
| [10 - Offboarding Verification](../screenshots/04-manual-baseline/10-manual-offboarding-verification.png) | Final disabled account status verification |

#### Related Documentation

- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Manual Benchmark Evidence Index](../screenshots/04-manual-baseline/README.md)
- [Employee Dataset Documentation](../data/README.md)
- [Manual Onboarding Dataset](../data/employees-manual-baseline.csv)
- [Manual Offboarding Dataset](../data/employees-manual-offboarding.csv)

### 12. Implementation Status

| Implementation Activity | Status |
|---|---|
| Active Directory Infrastructure | Complete |
| Development Environment Configuration | Complete |
| GitHub Repository Read Access | Validated |
| GitHub Repository Write Access | Validated |
| Employee Dataset Preparation | Complete |
| Initial Dataset Integrity Validation | Passed |
| Manual Onboarding Benchmark | Complete |
| Post-Benchmark Dataset Revision | Complete |
| Revised EMP014 Record Verification | Passed |
| Manual Offboarding Benchmark | Complete |
| Manual Performance Baseline | Established |
| Manual Benchmark Evidence Collection | Complete |
| PowerShell Onboarding Script Development | Pending |
| PowerShell Offboarding Script Development | Pending |
| Automated Functional Testing | Pending |
| Error-Handling Validation | Pending |
| Comparative Performance Evaluation | Pending |
| Final Project Acceptance | Pending |

### 13. Next Implementation Activities

The next implementation milestone will focus on developing the PowerShell employee lifecycle automation scripts.

Planned activities include:

1. Develop the employee onboarding PowerShell script.
2. Implement CSV input processing and required field validation.
3. Implement departmental organizational unit mapping.
4. Implement secure initial password handling.
5. Implement duplicate account detection.
6. Implement employee account creation and attribute verification.
7. Develop the employee offboarding PowerShell script.
8. Implement employee identity verification and account disabling.
9. Implement confirmation prompts, exception handling, and execution logging.
10. Conduct automated functional and performance testing.
11. Validate error-handling scenarios.
12. Compare automated results against the established manual performance baseline.

**Milestone Status:** Manual Benchmarking Complete

**Current Direct Project Cost:** $0.00

**Next Milestone:** PowerShell Employee Lifecycle Automation Development



---


## November 29, 2026 — Employee Onboarding Automation Development and Validation

### SDLC Phase

Development

### Objective

Develop, deploy, and validate a PowerShell-based employee onboarding solution capable of creating Active Directory employee accounts from a CSV dataset while improving processing efficiency, configuration accuracy, consistency, and operational safety.

### Development Environment

| Component | Configuration |
|---|---|
| Development Host | Physical Windows Desktop |
| Development Application | Visual Studio Code |
| Version Control | Git and GitHub |
| Execution Environment | DC01 Virtual Machine |
| Server Operating System | Windows Server 2022 Standard Evaluation |
| Execution PowerShell Version | 5.1.20348.558 |
| Active Directory Domain | corp.example.test |
| Domain Controller | DC01.corp.example.test |
| Deployment Directory | C:\ADLifecycle |
| Network | Isolated CorpLab Internal Network |

### Activities Completed

#### 1. Employee Onboarding Script Development

Developed the employee onboarding automation script:

`scripts/Invoke-EmployeeOnboarding.ps1`

The script was developed using a modular approach to separate environment validation, dataset processing, employee record validation, duplicate account detection, account provisioning, configuration verification, and execution reporting.

Implemented functionality includes:

- Parameterized CSV dataset selection.
- Active Directory module availability validation.
- Target domain and domain controller validation.
- Required CSV column validation.
- Employee record validation.
- Employee identifier and username format validation.
- Departmental organizational unit mapping.
- Organizational unit availability validation.
- Existing account detection using employee ID, username, and user principal name.
- Secure interactive temporary password entry.
- Active Directory employee account creation.
- Departmental organizational unit assignment.
- Required employee attribute configuration.
- Enabled account configuration.
- Required password change at initial logon.
- PowerShell ShouldProcess functionality.
- WhatIf execution previews.
- Confirm parameter support.
- Exception handling.
- Independent per-account configuration checks within the onboarding script.
- Structured execution results.
- Processing duration measurements.
- Employee and attribute accuracy calculations.
- Batch completion reporting.

The script was designed for compatibility with Windows PowerShell 5.1 and the Active Directory PowerShell module.

#### 2. Source Code Review and Syntax Validation

Reviewed the completed onboarding script before deployment.

The review included:

- PowerShell syntax and parameter declarations.
- Strict mode configuration.
- Execution timing boundaries.
- Organizational unit verification logic.
- WhatIf parameter propagation.
- Account creation attempt tracking.
- Batch completion calculations.
- Structured result reporting.

Identified issues were corrected before functional testing.

PowerShell parser validation confirmed zero source script syntax errors.

#### 3. Script Deployment and Integrity Validation

Established the following deployment directory structure on DC01:

```text
C:\ADLifecycle\
├── scripts\
├── data\
├── logs\
└── testing\
```

Transferred the onboarding script and standard employee onboarding CSV dataset from the physical development host to DC01.

Validated:

- Script availability.
- CSV dataset availability.
- PowerShell compatibility.
- Active Directory service availability.
- Script syntax.
- Employee record count.
- Absence of existing automated benchmark employee accounts.

Normalized SHA-256 hashes were used to verify that the source and deployed onboarding script contents matched.

Deployment validation was completed successfully.

#### 4. WhatIf Safety Testing

Executed the onboarding script using the WhatIf parameter before performing live account creation.

The initial safety test processed nine employee records without attempting or performing account creation.

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Previewed accounts | 9 |
| Attempted account creations | 0 |
| Accounts created | 0 |
| Execution failures | 0 |
| Execution duration | 0.94 seconds |

Independent directory verification confirmed that no automated benchmark employee accounts had been created.

The initial WhatIf safety test passed.

#### 5. Execution Reporting Correction

During initial WhatIf testing, the BatchCompletionPercent property was identified as missing from the execution summary.

The batch completion calculation existed within the script but had not been included in the structured summary object.

The source script was corrected, redeployed, and revalidated.

The subsequent WhatIf retest confirmed:

- Nine employee records previewed.
- Zero attempted account creations.
- Zero execution failures.
- Correct batch completion reporting.
- Zero existing automated benchmark accounts.

The retest completed in 0.95 seconds.

Normalized SHA-256 hash comparison confirmed that the corrected source and deployed onboarding scripts matched.

#### 6. Automated Employee Onboarding Benchmark

Executed the onboarding script against the standard nine-employee onboarding dataset.

The dataset contained three fictional employees from each department:

- Information Technology.
- Human Resources.
- Sales.

The initial execution produced the following script-reported results:

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Successful account creations | 9 |
| Attempted account creations | 9 |
| Rejected records | 0 |
| Skipped records | 0 |
| Execution failures | 0 |
| Verification failures | 0 |
| Passed attribute checks | 99 of 99 |
| Employee configuration accuracy | 100% |
| Attribute configuration accuracy | 100% |
| Batch completion | 100% |
| Total processing duration | 38.62 seconds |
| Average processing duration | 4.29 seconds |

The initial script execution reported successful completion.

#### 7. Manual and Automated Performance Comparison

Compared the initial automated onboarding execution against the previously established manual onboarding benchmark.

| Metric | Manual | Automated |
|---|---:|---:|
| Employee records | 9 | 9 |
| Total processing time | 1,148.00 seconds | 38.62 seconds |
| Average processing time | 127.56 seconds | 4.29 seconds |

The initial automated execution demonstrated:

- 1,109.38 seconds of measured processing time saved.
- 96.64% measured processing time reduction.
- Approximately 29.72 times the manual processing speed.

The measured execution time exceeded the project performance improvement target of at least 50%.

These results represent initial script execution performance rather than the complete independently validated onboarding outcome.

#### 8. Independent Verification Discrepancy

Following the initial automated onboarding execution, a virtual machine interruption required a restart.

Subsequent independent Active Directory verification identified that one expected employee account was missing.

| Attribute | Expected Value |
|---|---|
| Employee ID | EMP009 |
| Employee Name | Robert Hayes |
| Username | rhayes |
| Department | Sales |
| Job Title | Sales Associate |

Additional directory searches using the employee identifier, username, and employee name did not locate the account.

The initial independent verification produced the following results:

| Metric | Expected | Actual |
|---|---:|---:|
| Employee accounts | 9 | 8 |
| Verified employee records | 9 | 8 |
| Confirmed attribute checks | 99 | 88 |
| Employee configuration accuracy | 100% | 88.89% |

The initial independent verification failed to satisfy the project accuracy requirement.

Although the discrepancy was identified following the virtual machine restart, the available evidence did not conclusively establish its underlying cause.

The original execution results were retained to preserve an accurate development and testing history.

#### 9. Domain Controller Health Validation

Performed targeted domain controller diagnostic testing before corrective action.

```powershell
dcdiag /test:Advertising /test:Services /test:SysVolCheck /test:NetLogons
```

| Diagnostic Test | Result |
|---|---|
| Connectivity | Passed |
| Advertising | Passed |
| SysVolCheck | Passed |
| NetLogons | Passed |
| Services | Passed |

The tested domain controller functions were operational at the time of validation.

The diagnostic results did not establish the cause of the missing employee account.

#### 10. Automated Recovery and Duplicate Account Prevention

Reused the original employee onboarding dataset to evaluate whether the automation could identify existing accounts and provision only the missing employee account.

No modifications to the standard onboarding dataset were required.

First, executed a recovery preview using WhatIf.

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Existing accounts skipped | 8 |
| Missing accounts previewed | 1 |
| Attempted account creations | 0 |
| Execution failures | 0 |
| Preview duration | 1.37 seconds |

The preview correctly identified EMP009 as the only employee requiring account creation.

Subsequently executed the live recovery operation.

| Metric | Result |
|---|---:|
| Employee records processed | 9 |
| Existing accounts skipped | 8 |
| Accounts successfully recovered | 1 |
| Attempted account creations | 1 |
| Execution failures | 0 |
| Verification failures | 0 |
| Passed attribute checks | 11 of 11 |
| Attempted employee accuracy | 100% |
| Attribute accuracy | 100% |
| Batch completion | 11.11% |
| Recovery execution duration | 15.56 seconds |

The recovery operation successfully created the missing employee account without creating duplicate accounts.

The batch completion percentage of 11.11% was expected because eight employee accounts already existed and only one required provisioning.

This activity demonstrated the ability to safely rerun the onboarding automation against a partially completed dataset.

#### 11. Final Independent Account Verification

Following recovery, independently verified all nine employee accounts against the original onboarding dataset.

Each account was evaluated against eleven configuration requirements:

1. Employee ID.
2. First name.
3. Last name.
4. Display name.
5. Security Account Manager account name.
6. User principal name.
7. Department.
8. Job title.
9. Enabled account status.
10. Required password change at initial logon.
11. Organizational unit placement.

The final independent verification produced the following results:

| Metric | Expected | Actual | Status |
|---|---:|---:|---|
| Employee accounts | 9 | 9 | Passed |
| Verified employee accounts | 9 | 9 | Passed |
| Attribute checks | 99 | 99 | Passed |
| Employee configuration accuracy | 100% | 100% | Passed |
| Attribute configuration accuracy | 100% | 100% | Passed |

All nine employee accounts satisfied the required configuration checks.

The valid-record onboarding accuracy requirement was satisfied following corrective action and independent retesting.

#### 12. Recovery-Adjusted Performance Evaluation

Combined the initial automated onboarding execution duration with the live recovery execution duration.

| Activity | Duration |
|---|---:|
| Manual onboarding baseline | 1,148.00 seconds |
| Initial automated execution | 38.62 seconds |
| Automated recovery execution | 15.56 seconds |
| Combined automated execution | 54.18 seconds |
| Combined execution time saved | 1,093.82 seconds |
| Combined execution time reduction | 95.28% |

The combined automation execution duration remained below the maximum onboarding performance target of 574 seconds.

The combined execution measurement excludes the virtual machine interruption, restart, troubleshooting, diagnostic testing, recovery preview, and independent verification.

Therefore, the combined execution duration does not represent the complete end-to-end recovery time.

#### 13. Reusable Independent Verification Script Development

Developed a dedicated read-only PowerShell testing script:

`testing/Test-EmployeeOnboarding.ps1`

The script was developed to make independent employee configuration verification repeatable and separate from the account provisioning automation.

Implemented functionality includes:

- Parameterized CSV dataset selection.
- Active Directory domain validation.
- Required CSV column validation.
- Incomplete employee record detection.
- Duplicate employee identifier detection.
- Independent employee account queries.
- Missing account detection.
- Directory query exception handling.
- Eleven employee configuration checks.
- Dynamic verification totals.
- Failed attribute reporting.
- Employee and attribute accuracy calculations.
- Structured verification results.

The source script passed PowerShell syntax validation with zero detected errors.

The script was deployed to the DC01 testing directory and successfully executed against the standard employee onboarding dataset.

| Metric | Actual Result |
|---|---:|
| Expected employees | 9 |
| Verified employees | 9 |
| Failed employees | 0 |
| Missing employees | 0 |
| Verification errors | 0 |
| Expected attribute checks | 99 |
| Passed attribute checks | 99 |
| Employee configuration accuracy | 100% |
| Attribute configuration accuracy | 100% |
| Overall verification status | Passed |

The reusable verification script confirmed that all nine employee accounts continued to satisfy the required configuration checks at the time of execution.

The deployed verification script was functionally validated but was not independently hash-verified against the source file.

Additional negative-path testing of the verification script remains outstanding.

### Technical Decisions

| Decision | Rationale |
|---|---|
| Modular PowerShell script design | Improves readability, maintainability, and separation of responsibilities. |
| Parameterized CSV input | Supports reusable employee lifecycle processing. |
| Explicit domain controller targeting | Maintains consistent directory query and account provisioning targets. |
| Departmental organizational unit mapping | Provides consistent account placement. |
| Duplicate account detection | Prevents repeated provisioning of existing employee accounts. |
| Secure interactive password entry | Avoids storing plaintext passwords in scripts or CSV datasets. |
| WhatIf support | Allows account provisioning operations to be previewed before execution. |
| Structured execution results | Supports measurable performance and configuration reporting. |
| Independent verification script | Separates account provisioning from repeatable quality assurance. |
| Retention of initial and recovery results | Preserves accurate testing history and demonstrates corrective action. |
| Deferral of mixed-record error testing | Preserves the standard benchmark employee population for automated offboarding testing. |

### Issues Identified and Corrective Actions

| Issue | Corrective Action | Outcome |
|---|---|---|
| Missing batch completion summary property | Updated the structured execution summary, redeployed the script, and repeated WhatIf testing. | Resolved and retested successfully. |
| Missing EMP009 employee account during independent verification | Validated domain controller health, previewed recovery, and reran the onboarding automation against the original dataset. | Account recovered and independently verified. |
| Independent verification initially depended on manually executed commands | Developed and executed a reusable read-only verification script. | Standard dataset verification passed. |

The underlying cause of the missing employee account remains undetermined.

### Project Scope and Budget Impact

No additional software licenses, hardware purchases, cloud services, or direct project expenses were required during this development milestone.

The corrective actions remained within the approved employee lifecycle automation project scope.

The reusable verification script supports the existing project accuracy and evaluation requirements.

| Budget Item | Cost |
|---|---:|
| Additional software | $0.00 |
| Additional project hardware | $0.00 |
| Cloud services | $0.00 |
| Additional direct project expenses | $0.00 |
| Total direct project expenditure to date | $0.00 |

The previously documented personal desktop purchase remains outside the direct project budget.

### Requirements Progress

| Requirement Area | Current Status |
|---|---|
| CSV-driven employee processing | Valid-record functionality demonstrated |
| Automated employee account creation | Passed following recovery |
| Departmental organizational unit assignment | Passed |
| Existing employee account detection | Passed |
| Duplicate account prevention | Passed |
| WhatIf safety functionality | Passed |
| Explicit Confirm parameter testing | Pending |
| Valid-record onboarding configuration accuracy | Passed following recovery |
| Onboarding execution performance | Measured execution target exceeded |
| Secure password handling | Implemented and demonstrated for standard onboarding |
| Structured execution reporting | Passed for standard onboarding and recovery |
| Independent configuration verification | Passed |
| Reusable verification script | Standard dataset execution passed |
| Invalid input handling | Implemented in onboarding script; functional testing pending |
| Automated employee offboarding | Pending |
| Overall employee lifecycle acceptance testing | Pending |

### Supporting Documentation and Evidence

The following repository resources support this development milestone:

- [Employee Onboarding Automation Script](../scripts/Invoke-EmployeeOnboarding.ps1)
- [Independent Onboarding Verification Script](../testing/Test-EmployeeOnboarding.ps1)
- [Standard Employee Onboarding Dataset](../data/employees-onboarding.csv)
- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Automated Onboarding Test Results](../testing/automated-onboarding-results.md)
- [Automation Development Screenshot Evidence](../screenshots/03-automation-development/README.md)

### Evidence Inventory

| Evidence Category | Screenshot Count |
|---|---:|
| Initial Infrastructure Setup | 31 |
| Desktop Infrastructure | 17 |
| Automation Development | 16 |
| Manual Baseline | 10 |
| Total Project Screenshots | 74 |

### Limitations and Outstanding Risks

- The automated onboarding benchmark used nine fictional employee accounts.
- The underlying cause of the missing employee account remains undetermined.
- Long-term infrastructure stability and account persistence have not been established.
- Automated execution timing excludes independent verification and interruption recovery overhead.
- A shared temporary password was used as a laboratory simplification.
- Password change requirements were validated through directory attributes rather than interactive authentication.
- Mixed-record error handling tests remain pending.
- Explicit Confirm parameter behavior remains to be functionally tested.
- Production-scale performance and operational reliability have not been evaluated.

### Milestone Outcome

The valid-record employee onboarding automation was successfully developed, deployed, and demonstrated.

The initial automated execution achieved a 96.64% measured processing time reduction compared with the manual onboarding baseline.

Following identification and recovery of a missing employee account, the combined automation execution duration demonstrated a 95.28% measured processing time reduction.

Final independent verification and subsequent reusable verification script execution confirmed that all nine employee accounts satisfied all 99 required configuration checks.

The project demonstrated successful account provisioning, departmental organizational unit assignment, duplicate account prevention, safe execution previews, selective account recovery, and repeatable independent configuration validation.

The original failed independent verification remains documented alongside the successful corrective action and retest.

### Next Planned Activities

1. Complete the onboarding development documentation checkpoint.
2. Update project requirements and acceptance criteria tracking.
3. Update the main repository README.
4. Commit and push the onboarding development milestone to GitHub.
5. Develop the employee offboarding automation script.
6. Conduct automated offboarding safety and performance testing.
7. Independently verify disabled employee account configurations.
8. Conduct mixed-record onboarding and offboarding error handling tests.
9. Complete overall employee lifecycle acceptance testing.

### Current Project Status

Development — Employee Lifecycle Automation

**Valid-Record Onboarding Milestone: Passed Following Recovery**

**Automated Employee Offboarding: Pending**

**Overall Project Acceptance: Pending**


---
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


## November 29, 2026 — Employee Offboarding Automation Development and Validation

**SDLC Phase:** Development — Employee Lifecycle Automation

### Implementation Objectives

The objectives of this implementation milestone were to:

- Develop a reusable PowerShell employee offboarding automation script.
- Implement CSV-driven employee account deactivation.
- Validate employee identities before modifying Active Directory accounts.
- Restrict account processing to authorized departmental organizational units.
- Prevent unintended account modifications through non-destructive execution previews.
- Detect previously disabled employee accounts.
- Preserve existing employee account configuration during deactivation.
- Measure automated offboarding execution performance.
- Evaluate automated offboarding accuracy against project acceptance criteria.
- Develop a reusable independent configuration verification script.
- Collect supporting implementation and testing evidence.

### 1. Development Environment

The existing PowerShell development environment and isolated Active Directory laboratory were utilized for employee offboarding automation development.

| Component | Configuration |
|---|---|
| Development Host | Windows 11 Home |
| Development Editor | Visual Studio Code |
| Host PowerShell Version | 5.1.26100.9818 |
| Target Server | DC01 |
| Server Operating System | Windows Server 2022 Standard Evaluation |
| Server PowerShell Version | 5.1.20348.558 |
| Active Directory Domain | corp.example.test |
| Domain Distinguished Name | DC=corp,DC=example,DC=test |
| Required PowerShell Module | ActiveDirectory |
| Authorized Organizational Units | IT, HR, Sales |
| Deployment Directory | C:\ADLifecycle |
| Standard Employee Population | EMP001–EMP009 |

The employee accounts successfully provisioned and independently verified during the preceding onboarding development milestone were retained for automated offboarding testing.

No additional infrastructure changes were required.

### 2. Employee Offboarding Script Development

The following PowerShell automation script was developed:

` scripts/Invoke-EmployeeOffboarding.ps1 `

The script was designed to process employee offboarding requests using structured CSV input and native Active Directory PowerShell administration commands.

#### 2.1 CSV Input Requirements

The offboarding automation requires the following employee request attributes:

| Attribute | Purpose |
|---|---|
| EmployeeID | Employee identity verification |
| Username | Active Directory account identification |
| Reason | Offboarding request context and execution reporting |

The standard offboarding dataset contains nine employee requests corresponding to the previously provisioned automated onboarding population.

#### 2.2 Implemented Functionality

The script implements the following capabilities:

- Active Directory environment validation.
- Required PowerShell module validation.
- CSV file existence and content validation.
- Required CSV column validation.
- Employee record completeness validation.
- Employee identifier format validation.
- Username format validation.
- Active Directory account lookup.
- Employee identity matching.
- Authorized organizational unit validation.
- Previously disabled account detection.
- ShouldProcess support.
- WhatIf execution previews.
- Explicit Confirm parameter support.
- Account deactivation using Disable-ADAccount.
- Post-deactivation configuration verification.
- Per-employee exception handling.
- Continued batch processing following individual request failures.
- Execution time measurement.
- Structured employee processing results.
- Employee accuracy calculations.
- Configuration accuracy calculations.
- Batch completion reporting.

The script was designed to disable employee accounts rather than permanently delete them.

#### 2.3 Account Processing Workflow

The implemented offboarding workflow consists of the following activities:

1. Validate the Active Directory environment.
2. Import and validate the employee offboarding CSV.
3. Validate the individual employee request.
4. Locate the corresponding Active Directory account.
5. Verify the employee identifier and username.
6. Verify direct membership within an authorized employee organizational unit.
7. Determine whether the account is already disabled.
8. Evaluate ShouldProcess authorization.
9. Retain the original employee account configuration.
10. Revalidate the target account before modification.
11. Disable the employee account.
12. Retrieve and verify the resulting account configuration.
13. Record the employee processing outcome.
14. Continue processing remaining employee requests.
15. Generate the execution summary.

#### 2.4 Structured Processing Outcomes

| Processing Status | Description |
|---|---|
| Success | Account successfully disabled and configuration verification passed |
| Rejected | Employee request failed validation or identity requirements |
| Skipped | Account was already disabled |
| Failed | An exception prevented successful processing |
| VerificationFailed | Account modification occurred but required verification did not pass |
| Preview | Proposed account modification displayed without execution |
| Declined | Account modification was not authorized through confirmation |

The script distinguishes attempted account modifications from rejected, skipped, previewed, and declined requests.

This distinction supports more accurate interpretation of execution results and prevents non-executed operations from being incorrectly counted as successful deactivations.

The standard benchmark demonstrated successful processing and preview behavior. Remaining processing outcomes require additional functional testing.

### 3. Code Review and Safety Improvements

Before deployment, the offboarding script was reviewed to strengthen employee identity validation and account modification safeguards.

| Improvement | Implementation Purpose |
|---|---|
| Authorized organizational unit list | Restrict processing to designated employee organizational units |
| Case-sensitive employee ID format validation | Enforce the defined employee identifier format |
| Direct organizational unit membership validation | Prevent processing accounts outside the authorized employee structure |
| Case-sensitive identity comparisons | Require exact employee identifier and username matches |
| Pre-modification account revalidation | Recheck account identity and authorized OU membership before deactivation |
| Explicit WhatIf propagation | Preserve non-destructive execution behavior when invoking Disable-ADAccount |

The authorized employee organizational units were defined as:

- OU=IT,DC=corp,DC=example,DC=test
- OU=HR,DC=corp,DC=example,DC=test
- OU=Sales,DC=corp,DC=example,DC=test

The organizational unit validation function evaluates direct membership within the authorized employee organizational units.

The implemented safeguards are application-level controls and do not replace Active Directory access control permissions or delegated administrative privileges.

Negative testing of unauthorized organizational unit processing remains pending.

### 4. Host-Side PowerShell Syntax Validation

The completed offboarding script was evaluated using the Windows PowerShell parser before deployment.

| Validation Measurement | Result |
|---|---|
| Script | Invoke-EmployeeOffboarding.ps1 |
| PowerShell Version | 5.1.26100.9818 |
| Detected Syntax Errors | 0 |
| Syntax Validation | Passed |

Successful syntax validation established that the script could be parsed by the selected development compatibility environment.

Syntax validation alone does not establish complete functional correctness.

Supporting evidence:

[17 - Offboarding Script Syntax Validation](../screenshots/03-automation-development/17-offboarding-script-syntax-validation.png)

### 5. Script Deployment and Integrity Validation

The offboarding script and standard employee offboarding dataset were transferred from the physical development host to DC01 using the established host-to-guest clipboard transfer procedure.

#### 5.1 Deployment Configuration

| Component | Deployment Location |
|---|---|
| Employee Offboarding Script | C:\ADLifecycle\scripts\Invoke-EmployeeOffboarding.ps1 |
| Standard Offboarding Dataset | C:\ADLifecycle\data\employees-offboarding.csv |
| Verification Directory | C:\ADLifecycle\testing |
| Local Configuration Snapshot Directory | C:\ADLifecycle\logs |

The deployed offboarding script had a recorded file size of 32,520 bytes.

#### 5.2 Deployment Integrity Verification

Normalized SHA-256 hashes were calculated for the source and deployed script and dataset.

Normalization included:

- Converting CRLF line endings to LF.
- Removing trailing whitespace at the end of the document.
- Encoding the normalized content using UTF-8.

| Component | Normalized SHA-256 |
|---|---|
| Employee Offboarding Script | A8AA33F1C6627B4EE5DB1F9C2930029AE5EE593CC7B7834C3F9048D0278075EA |
| Standard Offboarding Dataset | AE3F46F52522D997EF7BFD62DFB768CB25FCB95F7D84646DBF80BE366DE8F77D |

The source and deployed normalized hashes matched for both components.

The recorded hashes establish normalized content equivalence at the time of deployment validation rather than byte-for-byte file equality.

#### 5.3 Server-Side Deployment Validation

| Validation Activity | Result |
|---|---|
| Offboarding Script Availability | Passed |
| Offboarding Dataset Availability | Passed |
| Script Integrity Verification | Passed |
| Dataset Integrity Verification | Passed |
| Server PowerShell Compatibility | Passed |
| Server-Side Syntax Errors | 0 |
| Imported Employee Requests | 9 |
| Active Directory Domain Services | Running |
| DNS Server | Running |
| Active Directory Web Services | Running |
| Overall Deployment Validation | Passed |

Supporting evidence:

[18 - Offboarding Deployment Validation](../screenshots/03-automation-development/18-offboarding-deployment-validation.png)

### 6. Pre-Deactivation Account Validation

Before automated offboarding, the nine target employee accounts were independently retrieved from Active Directory.

The validation confirmed employee account existence, employee identifiers, usernames, departmental attributes, and enabled account status.

| Employee ID | Username | Department | Enabled |
|---|---|---|---|
| EMP001 | jmitchell | IT | True |
| EMP002 | sbennett | IT | True |
| EMP003 | mreed | IT | True |
| EMP004 | ecarter | HR | True |
| EMP005 | dbrooks | HR | True |
| EMP006 | jmorgan | HR | True |
| EMP007 | dturner | Sales | True |
| EMP008 | acollins | Sales | True |
| EMP009 | rhayes | Sales | True |

#### Pre-Deactivation Validation Results

| Measurement | Expected | Actual | Status |
|---|---:|---:|---|
| Employee Accounts | 9 | 9 | Passed |
| Retrieved Accounts | 9 | 9 | Passed |
| Enabled Accounts | 9 | 9 | Passed |
| Disabled Accounts | 0 | 0 | Passed |

The results established that all nine standard employee accounts were eligible for automated deactivation.

Supporting evidence:

[19 - Offboarding Pre-Deactivation Validation](../screenshots/03-automation-development/19-offboarding-pre-deactivation-validation.png)

### 7. Persistent Pre-Offboarding Configuration Snapshot

A persistent configuration snapshot was created before executing the automated offboarding benchmark.

The snapshot was intended to provide an independent reference for evaluating account configuration preservation following deactivation.

The selected employee account properties were exported using the PowerShell Export-Clixml cmdlet.

Snapshot location:

` C:\ADLifecycle\logs\pre-offboarding-configuration.xml `

#### 7.1 Snapshot Configuration Properties

The snapshot retained the following properties:

- EmployeeID
- SamAccountName
- Enabled
- ObjectGUID
- SID
- DistinguishedName
- GivenName
- Surname
- DisplayName
- UserPrincipalName
- Department
- Title
- MemberOf
- pwdLastSet
- Name

#### 7.2 Snapshot Validation

| Measurement | Result |
|---|---|
| Snapshot File Exists | True |
| Saved Employee Accounts | 9 |
| Enabled Employee Accounts | 9 |
| Snapshot File Size | 49,808 bytes |
| Snapshot Import Validation | Passed |

The configuration snapshot was successfully imported and validated before automated offboarding execution.

The original snapshot was retained without modification to preserve the pre-deactivation configuration reference.

The raw XML snapshot remains within the isolated laboratory environment and is excluded from the GitHub repository.

No separate screenshot was collected for snapshot creation. The validation results were recorded in the automated offboarding test documentation.

### 8. Offboarding WhatIf Safety Testing

Before performing actual employee account deactivation, the offboarding script was executed using the WhatIf and Verbose parameters.

#### 8.1 Preview Execution

```powershell
$OffboardingPreview = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv" `
    -WhatIf `
    -Verbose
```

The purpose of this test was to verify that the automation could evaluate valid employee requests and display proposed account modifications without disabling employee accounts.

#### 8.2 Preview Execution Results

| Measurement | Actual Result |
|---|---:|
| Total Requests | 9 |
| Successful Accounts | 0 |
| Rejected Accounts | 0 |
| Skipped Accounts | 0 |
| Failed Accounts | 0 |
| Verification Failures | 0 |
| Previewed Accounts | 9 |
| Declined Accounts | 0 |
| Attempted Accounts | 0 |
| Total Attribute Checks | 0 |
| Passed Attribute Checks | 0 |
| Employee Accuracy | N/A |
| Attribute Accuracy | N/A |
| Batch Completion | N/A |
| Elapsed Time | 1.42 seconds |
| Average Processing Time | 0.16 seconds |

All nine employee requests returned a Preview status.

No employee account deactivations were attempted.

Accuracy and batch completion measurements were reported as not applicable because no account modifications occurred.

Supporting evidence:

[20 - Offboarding WhatIf Execution](../screenshots/03-automation-development/20-offboarding-whatif-execution.png)

#### 8.3 Independent WhatIf Verification

Following preview execution, Active Directory was independently queried to determine whether any employee account status had changed.

| Measurement | Expected | Actual | Status |
|---|---:|---:|---|
| Retrieved Accounts | 9 | 9 | Passed |
| Enabled Accounts | 9 | 9 | Passed |
| Disabled Accounts | 0 | 0 | Passed |

All nine employee accounts remained enabled following preview execution.

The standard WhatIf safety test passed.

This independent verification established account status preservation but did not compare every configuration property against the original snapshot.

Supporting evidence:

[21 - Offboarding WhatIf Verification](../screenshots/03-automation-development/21-offboarding-whatif-verification.png)

### 9. Automated Employee Offboarding Benchmark

Following successful deployment validation and WhatIf safety testing, the standard employee offboarding benchmark was executed.

#### 9.1 Benchmark Execution

```powershell
$OffboardingResults = .\scripts\Invoke-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv"
```

The script was executed without WhatIf, Verbose, or explicit Confirm parameters.

Execution duration was measured using the script's internal stopwatch.

#### 9.2 Benchmark Processing Results

| Measurement | Actual Result |
|---|---:|
| Total Requests | 9 |
| Successful Accounts | 9 |
| Rejected Accounts | 0 |
| Skipped Accounts | 0 |
| Failed Accounts | 0 |
| Verification Failures | 0 |
| Previewed Accounts | 0 |
| Declined Accounts | 0 |
| Attempted Accounts | 9 |
| Total Attribute Checks | 135 |
| Passed Attribute Checks | 135 |
| Employee Accuracy | 100% |
| Attribute Accuracy | 100% |
| Batch Completion | 100% |
| Elapsed Time | 1.33 seconds |
| Average Processing Time | 0.15 seconds |

All nine employee accounts were successfully disabled during the initial automated offboarding benchmark.

All internal configuration verification checks passed.

No corrective benchmark execution was required.

Supporting evidence:

[22 - Offboarding Benchmark Execution](../screenshots/03-automation-development/22-offboarding-benchmark-execution.png)

### 10. Automated Offboarding Performance Evaluation

The automated benchmark was compared against the previously established manual employee offboarding baseline.

#### 10.1 Manual and Automated Performance Comparison

| Performance Metric | Manual | Automated |
|---|---:|---:|
| Employee Requests | 9 | 9 |
| Successfully Disabled Accounts | 9 | 9 |
| Employee Accuracy | 100% | 100% |
| Total Processing Duration | 258.00 seconds | 1.33 seconds |
| Average Processing Duration | 28.67 seconds | 0.15 seconds |

#### 10.2 Processing Time Reduction

The measured processing time reduction was calculated using the following formula:

```text
Time Reduction (%) =
((Manual Time - Automated Time) / Manual Time) x 100
```

Calculation:

```text
((258.00 - 1.33) / 258.00) x 100 = 99.48%
```

#### 10.3 Processing Time Saved

```text
258.00 - 1.33 = 256.67 seconds
```

The automated offboarding benchmark demonstrated a measured processing time savings of 4 minutes and 16.67 seconds.

#### 10.4 Performance Acceptance Evaluation

| Acceptance Measurement | Required | Actual | Status |
|---|---:|---:|---|
| Minimum Processing Time Reduction | 50% | 99.48% | Passed |
| Maximum Automated Execution Duration | 129 seconds | 1.33 seconds | Passed |
| Employee Offboarding Accuracy | 100% | 100% | Passed |
| Internal Configuration Accuracy | 100% | 100% | Passed |
| Batch Completion | 100% | 100% | Passed |

The automated offboarding benchmark exceeded the measured processing time reduction target by 49.48 percentage points.

The recorded performance improvement represents measured script execution performance rather than a fully equivalent end-to-end operational comparison.

The manual benchmark included final account verification activities, while the automated benchmark included internal verification but excluded separate independent verification activities.

### 11. Independent Post-Offboarding Account Verification

Following automated offboarding execution, Active Directory was independently queried to verify that all nine employee accounts remained present and were disabled.

| Employee ID | Username | Department | Enabled |
|---|---|---|---|
| EMP001 | jmitchell | IT | False |
| EMP002 | sbennett | IT | False |
| EMP003 | mreed | IT | False |
| EMP004 | ecarter | HR | False |
| EMP005 | dbrooks | HR | False |
| EMP006 | jmorgan | HR | False |
| EMP007 | dturner | Sales | False |
| EMP008 | acollins | Sales | False |
| EMP009 | rhayes | Sales | False |

#### Independent Account Verification Results

| Measurement | Expected | Actual | Status |
|---|---:|---:|---|
| Employee Accounts | 9 | 9 | Passed |
| Retrieved Accounts | 9 | 9 | Passed |
| Enabled Accounts | 0 | 0 | Passed |
| Disabled Accounts | 9 | 9 | Passed |
| Employee Deactivation Accuracy | 100% | 100% | Passed |

The independent verification confirmed successful account deactivation for all nine standard employee requests.

Supporting evidence:

[23 - Offboarding Independent Account Verification](../screenshots/03-automation-development/23-offboarding-independent-account-verification.png)

### 12. Independent Configuration Preservation Verification

Account deactivation alone was not considered sufficient to establish complete offboarding accuracy.

The current employee account configurations were independently compared against the persistent pre-offboarding configuration snapshot.

The original snapshot was imported using the PowerShell Import-Clixml cmdlet.

Employee accounts were retrieved using their original object GUIDs to verify persistent account identity.

#### 12.1 Configuration Verification Criteria

| Verification ID | Configuration Property | Expected Result |
|---|---|---|
| OFF-V01 | Object GUID | Unchanged |
| OFF-V02 | Employee ID | Unchanged |
| OFF-V03 | SAM Account Name | Unchanged |
| OFF-V04 | Enabled Status | False |
| OFF-V05 | Distinguished Name | Unchanged |
| OFF-V06 | Given Name | Unchanged |
| OFF-V07 | Surname | Unchanged |
| OFF-V08 | Display Name | Unchanged |
| OFF-V09 | User Principal Name | Unchanged |
| OFF-V10 | Department | Unchanged |
| OFF-V11 | Job Title | Unchanged |
| OFF-V12 | Direct Group Membership | Unchanged |
| OFF-V13 | Password Last-Set Attribute | Unchanged |
| OFF-V14 | Account Name | Unchanged |
| OFF-V15 | Security Identifier | Unchanged |

Fifteen configuration checks were performed for each employee account, resulting in 135 expected verification checks.

#### 12.2 Independent Configuration Results

| Employee ID | Username | Passed Checks | Total Checks | Status |
|---|---|---:|---:|---|
| EMP001 | jmitchell | 15 | 15 | Passed |
| EMP002 | sbennett | 15 | 15 | Passed |
| EMP003 | mreed | 15 | 15 | Passed |
| EMP004 | ecarter | 15 | 15 | Passed |
| EMP005 | dbrooks | 15 | 15 | Passed |
| EMP006 | jmorgan | 15 | 15 | Passed |
| EMP007 | dturner | 15 | 15 | Passed |
| EMP008 | acollins | 15 | 15 | Passed |
| EMP009 | rhayes | 15 | 15 | Passed |
| Total | | 135 | 135 | Passed |

#### 12.3 Configuration Verification Summary

| Measurement | Result |
|---|---:|
| Expected Accounts | 9 |
| Verified Accounts | 9 |
| Passed Accounts | 9 |
| Failed Accounts | 0 |
| Total Configuration Checks | 135 |
| Passed Configuration Checks | 135 |
| Employee Accuracy | 100% |
| Configuration Accuracy | 100% |

All fourteen selected account configuration properties were preserved for each employee account while the enabled status was intentionally changed to False.

The verification established preservation of the selected account properties rather than every possible Active Directory attribute.

Supporting evidence:

[24 - Offboarding Independent Configuration Verification](../screenshots/03-automation-development/24-offboarding-independent-configuration-verification.png)

### 13. Reusable Independent Offboarding Verification Script

A dedicated read-only PowerShell verification script was developed to improve the reproducibility and maintainability of independent offboarding configuration testing.

Repository location:

` testing/Test-EmployeeOffboarding.ps1 `

Server deployment location:

` C:\ADLifecycle\testing\Test-EmployeeOffboarding.ps1 `

#### 13.1 Verification Script Functionality

The reusable verification script implements:

- Active Directory environment validation.
- Required CSV column validation.
- Employee identity format validation.
- Duplicate employee identifier detection.
- Duplicate username detection.
- Configuration snapshot validation.
- Duplicate snapshot object GUID detection.
- CSV and snapshot identity matching.
- Persistent account lookup using object GUIDs.
- Independent employee account status verification.
- Independent configuration preservation verification.
- Missing account detection.
- Per-employee exception handling.
- Structured verification results.
- Employee accuracy calculations.
- Configuration accuracy calculations.
- Overall verification status reporting.

The verification script does not create, disable, enable, delete, relocate, or otherwise modify employee accounts.

#### 13.2 Verification Script Deployment

| Validation Activity | Result |
|---|---|
| Verification Script Development | Complete |
| Host PowerShell Version | 5.1.26100.9818 |
| Host-Side Syntax Errors | 0 |
| Server Deployment | Complete |
| Normalized Source and Deployed Hashes | Matching |
| Functional Execution | Passed |

The normalized source and deployed hashes were confirmed to match.

The exact normalized verification script hash and separate server-side parser output were not retained in the recorded test results.

#### 13.3 Reusable Verification Execution

```powershell
$IndependentOffboardingVerification = `
    .\testing\Test-EmployeeOffboarding.ps1 `
    -CsvPath ".\data\employees-offboarding.csv" `
    -SnapshotPath ".\logs\pre-offboarding-configuration.xml"
```

The verification script successfully validated the Active Directory environment, employee CSV, configuration snapshot, and matching employee identities.

#### 13.4 Reusable Verification Results

| Measurement | Expected | Actual | Status |
|---|---:|---:|---|
| Expected Accounts | 9 | 9 | Passed |
| Verified Accounts | 9 | 9 | Passed |
| Existing Accounts | 9 | 9 | Passed |
| Missing Accounts | 0 | 0 | Passed |
| Unknown Accounts | 0 | 0 | Passed |
| Enabled Accounts | 0 | 0 | Passed |
| Disabled Accounts | 9 | 9 | Passed |
| Passed Accounts | 9 | 9 | Passed |
| Failed Accounts | 0 | 0 | Passed |
| Total Configuration Checks | 135 | 135 | Passed |
| Passed Configuration Checks | 135 | 135 | Passed |
| Employee Accuracy | 100% | 100% | Passed |
| Configuration Accuracy | 100% | 100% | Passed |
| Overall Status | Passed | Passed | Passed |

The reusable verification script independently reproduced the successful configuration preservation results.

Supporting evidence:

[25 - Offboarding Reusable Verification Execution](../screenshots/03-automation-development/25-offboarding-reusable-verification-execution.png)

### 14. Consolidated Employee Lifecycle Performance Evaluation

Following completion of the standard onboarding and offboarding benchmarks, the measured results were consolidated to evaluate overall employee lifecycle automation performance.

#### 14.1 Processing Duration Comparison

| Operation | Manual Duration | Automated Duration | Time Reduction |
|---|---:|---:|---:|
| Employee Onboarding | 1,148.00 seconds | 54.18 seconds | 95.28% |
| Employee Offboarding | 258.00 seconds | 1.33 seconds | 99.48% |
| Combined Employee Lifecycle | 1,406.00 seconds | 55.51 seconds | 96.05% |

The automated onboarding duration includes the initial 38.62-second execution and subsequent 15.56-second recovery execution.

The automated offboarding duration represents the initial successful execution without corrective processing.

#### 14.2 Combined Processing Time Reduction

```text
((1406.00 - 55.51) / 1406.00) x 100 = 96.05%
```

#### 14.3 Combined Processing Time Saved

```text
1406.00 - 55.51 = 1350.49 seconds
```

The combined measured processing time savings was 22 minutes and 30.49 seconds.

#### 14.4 Combined Performance Acceptance

| Measurement | Required | Actual | Status |
|---|---:|---:|---|
| Onboarding Execution Duration | Maximum 574 seconds | 54.18 seconds | Passed |
| Offboarding Execution Duration | Maximum 129 seconds | 1.33 seconds | Passed |
| Combined Execution Duration | Maximum 703 seconds | 55.51 seconds | Passed |
| Combined Measured Time Reduction | Minimum 50% | 96.05% | Passed |

The combined standard employee lifecycle benchmarks exceeded the measured processing time reduction target by 46.05 percentage points.

#### 14.5 Employee Accuracy Comparison

| Operation | Manual Accuracy | Final Automated Accuracy |
|---|---:|---:|
| Employee Onboarding | 88.89% | 100% |
| Employee Offboarding | 100% | 100% |

The original manual onboarding accuracy reflects the identified EMP014 spelling and username discrepancy before the subsequent dataset correction.

The final automated onboarding accuracy reflects successful recovery and independent verification following the missing EMP009 account discrepancy.

The original automated onboarding verification failure remains documented separately from the successful recovery results.

#### 14.6 Independent Configuration Verification Summary

| Operation | Verified Employees | Passed Checks | Total Checks | Accuracy |
|---|---:|---:|---:|---:|
| Final Onboarding Verification | 9 | 99 | 99 | 100% |
| Offboarding Verification | 9 | 135 | 135 | 100% |
| Combined Configuration Checks | 18 account-operation verifications | 234 | 234 | 100% |

The combined verification count represents 18 account-operation verifications across nine unique automated benchmark employee accounts.

The onboarding and offboarding checks represent different configuration requirements and are retained as separate acceptance measurements.

The consolidated execution durations exclude independent verification, deployment, documentation, screenshot collection, and onboarding interruption recovery overhead.

The measured results therefore establish substantial script execution improvements but do not independently establish an equivalent end-to-end operational time reduction.

### 15. Security and Operational Considerations

The following security and operational practices were incorporated during offboarding development:

- Fictional employee data was used throughout testing.
- All account modifications occurred within the isolated laboratory.
- Employee identifiers and usernames were validated before account modification.
- Authorized organizational unit membership was evaluated before deactivation.
- Target account identity was revalidated before modification.
- Employee accounts were disabled rather than permanently deleted.
- Existing account configuration was retained for independent verification.
- Non-destructive execution previews were performed before live processing.
- Raw configuration snapshots were retained locally.
- Authentication credentials were excluded from repository documentation.
- Independent verification scripts performed read-only operations.

The offboarding script does not intentionally remove group memberships, reset passwords, relocate accounts, or delete employee objects.

Account deactivation does not establish immediate termination of existing authenticated sessions.

The organizational unit safeguards do not replace properly configured Active Directory permissions or delegated administrative access.

### 16. Technical Competencies Demonstrated

This implementation milestone demonstrated the following competencies:

- Windows PowerShell automation development.
- Active Directory employee lifecycle administration.
- CSV-driven batch account processing.
- Employee identity and attribute validation.
- Active Directory organizational unit administration.
- Account deactivation using native administration cmdlets.
- PowerShell advanced functions.
- ShouldProcess implementation.
- WhatIf and Confirm parameter implementation.
- Structured exception handling.
- Per-record processing and result classification.
- PowerShell syntax validation.
- SHA-256 deployment integrity verification.
- Persistent configuration snapshot creation.
- XML serialization and deserialization.
- Object GUID and security identifier verification.
- Direct group membership comparison.
- Independent account configuration verification.
- Read-only verification script development.
- Automated execution time measurement.
- Quantitative performance evaluation.
- Accuracy and acceptance criteria analysis.
- Technical documentation and evidence management.

Explicit confirmation behavior, unauthorized organizational unit rejection, and mixed-request error handling require subsequent functional validation.

### 17. Project Scope and Budget Assessment

The employee offboarding automation milestone maintained the original project scope and intended deliverables.

The implementation utilized the existing Windows Server laboratory, Active Directory PowerShell module, development environment, and fictional employee datasets.

The reusable verification script and persistent configuration snapshot were introduced to improve testing reproducibility and provide stronger evidence of configuration preservation.

These additions support the original accuracy and evaluation objectives without introducing external systems or expanding the functional scope into production identity management.

| Cost Category | Additional Project Cost |
|---|---:|
| PowerShell Development Tools | $0.00 |
| Active Directory Administration Tools | $0.00 |
| Additional Software | $0.00 |
| Additional Project Hardware | $0.00 |
| Configuration Snapshot Storage | $0.00 |
| Verification Script Development | $0.00 |
| Documentation and Evidence Collection | $0.00 |
| Total Additional Milestone Cost | $0.00 |
| Cumulative Direct Project Cost | $0.00 |

The previously documented personal desktop purchase remains outside the direct project budget.

### 18. Requirements Progress

| Requirement Area | Current Status |
|---|---|
| CSV-Driven Employee Onboarding | Standard Dataset Passed Following Recovery |
| CSV-Driven Employee Offboarding | Standard Dataset Passed |
| Automated Employee Account Creation | Passed Following Recovery |
| Departmental Organizational Unit Assignment | Passed |
| Existing Employee Account Detection | Demonstrated During Onboarding Recovery |
| Duplicate Account Prevention | Passed During Onboarding Recovery |
| Employee Identity Matching | Standard Offboarding Passed |
| Authorized Organizational Unit Validation | Implemented; Negative Testing Pending |
| Previously Disabled Account Detection | Implemented; Functional Testing Pending |
| Automated Employee Account Deactivation | Passed |
| Account Configuration Preservation | Passed for Selected Properties |
| Onboarding WhatIf Safety Functionality | Passed |
| Offboarding WhatIf Safety Functionality | Passed |
| Explicit Confirm Parameter Testing | Pending |
| Standard Onboarding Configuration Accuracy | 100% Following Recovery |
| Standard Offboarding Configuration Accuracy | 100% |
| Onboarding Execution Performance | Measured Execution Target Exceeded |
| Offboarding Execution Performance | Measured Execution Target Exceeded |
| Combined Lifecycle Execution Performance | Measured Execution Target Exceeded |
| Structured Execution Reporting | Standard Benchmarks Passed |
| Independent Onboarding Verification | Passed Following Recovery |
| Independent Offboarding Verification | Passed |
| Reusable Onboarding Verification Script | Standard Dataset Passed |
| Reusable Offboarding Verification Script | Standard Dataset Passed |
| Mixed-Record Input Validation | Implemented; Functional Testing Pending |
| Overall Employee Lifecycle Acceptance Testing | Pending |

The standard valid-record automation functionality has been demonstrated for both employee lifecycle operations.

Final acceptance remains dependent on successful completion of the outstanding error handling and safety tests.

### 19. Supporting Documentation and Evidence

The following repository resources support this implementation milestone:

- [Employee Onboarding Automation Script](../scripts/Invoke-EmployeeOnboarding.ps1)
- [Employee Offboarding Automation Script](../scripts/Invoke-EmployeeOffboarding.ps1)
- [Independent Onboarding Verification Script](../testing/Test-EmployeeOnboarding.ps1)
- [Independent Offboarding Verification Script](../testing/Test-EmployeeOffboarding.ps1)
- [Standard Employee Offboarding Dataset](../data/employees-offboarding.csv)
- [Employee Dataset Documentation](../data/README.md)
- [Manual Benchmark Results](../testing/manual-baseline-results.md)
- [Automated Onboarding Test Results](../testing/automated-onboarding-results.md)
- [Automated Offboarding Test Results](../testing/automated-offboarding-results.md)
- [Automation Development Screenshot Evidence](../screenshots/03-automation-development/README.md)

#### 19.1 Offboarding Evidence Inventory

| Evidence ID | Screenshot |
|---|---|
| 17 | [Offboarding Script Syntax Validation](../screenshots/03-automation-development/17-offboarding-script-syntax-validation.png) |
| 18 | [Offboarding Deployment Validation](../screenshots/03-automation-development/18-offboarding-deployment-validation.png) |
| 19 | [Offboarding Pre-Deactivation Validation](../screenshots/03-automation-development/19-offboarding-pre-deactivation-validation.png) |
| 20 | [Offboarding WhatIf Execution](../screenshots/03-automation-development/20-offboarding-whatif-execution.png) |
| 21 | [Offboarding WhatIf Verification](../screenshots/03-automation-development/21-offboarding-whatif-verification.png) |
| 22 | [Offboarding Benchmark Execution](../screenshots/03-automation-development/22-offboarding-benchmark-execution.png) |
| 23 | [Offboarding Independent Account Verification](../screenshots/03-automation-development/23-offboarding-independent-account-verification.png) |
| 24 | [Offboarding Independent Configuration Verification](../screenshots/03-automation-development/24-offboarding-independent-configuration-verification.png) |
| 25 | [Offboarding Reusable Verification Execution](../screenshots/03-automation-development/25-offboarding-reusable-verification-execution.png) |

#### 19.2 Consolidated Evidence Inventory

| Evidence Category | Screenshot Count |
|---|---:|
| Initial Infrastructure Setup | 31 |
| Desktop Infrastructure | 17 |
| Automation Development | 25 |
| Manual Baseline | 10 |
| Total Project Screenshots | 83 |

The current screenshot inventory validation confirmed the presence of all 25 automation development screenshots, including the nine new offboarding screenshots.

All 25 automation development screenshots had nonzero file sizes.

The total project screenshot count was independently confirmed as 83 through a recursive repository inventory.

Individual counts for the remaining evidence directories were carried forward from the previous inventory.

### 20. Limitations and Outstanding Risks

The following limitations apply to the completed offboarding development milestone:

- The standard automated offboarding benchmark contained nine fictional employee accounts.
- Only one standard live automated offboarding benchmark was performed.
- The results do not establish performance at enterprise scale.
- The manual and automated timing boundaries are not fully equivalent.
- Automated execution timing excludes separate independent verification.
- The combined automation duration excludes onboarding interruption and recovery troubleshooting overhead.
- Long-term infrastructure stability and account persistence have not been formally established.
- Configuration preservation verification covers selected properties rather than every Active Directory attribute.
- Direct group membership verification does not establish preservation of primary, nested, or effective group memberships.
- Password last-set verification does not independently establish preservation of password contents.
- Account deactivation does not establish immediate termination of existing authenticated sessions.
- Organizational unit restrictions are application-level safeguards rather than Active Directory permission boundaries.
- Concurrent account modifications were not evaluated.
- Multi-domain and production Active Directory environments were not evaluated.
- The exact normalized hash of the reusable offboarding verification script was not retained.
- Mixed valid and invalid request handling remains pending.
- Previously disabled account handling requires functional validation.
- Unauthorized organizational unit rejection requires functional validation.
- Explicit Confirm parameter and declined operation behavior require functional validation.
- Overall project acceptance remains pending.

These limitations will be considered during final project evaluation.

### 21. Milestone Outcome

The standard employee offboarding automation was successfully developed, deployed, and functionally verified within the isolated Active Directory laboratory.

The automation successfully disabled all nine employee accounts during the initial live benchmark.

The automated offboarding benchmark completed in 1.33 seconds compared with the manual processing baseline of 258 seconds, demonstrating a measured processing time reduction of 99.48%.

Independent account verification confirmed that all nine employee accounts remained present and were disabled.

Independent configuration preservation verification confirmed that all 135 required configuration checks passed.

The reusable independent offboarding verification script subsequently reproduced the successful verification results.

The combined standard employee lifecycle benchmarks demonstrated a measured processing time reduction of 96.05%, with final independent verification confirming 100% employee accuracy for both standard automated operations.

The nine standard automated benchmark accounts remain disabled following successful offboarding verification.

The nine manual benchmark employee accounts also remain disabled following the previously completed manual offboarding milestone.

The project has demonstrated standard CSV-driven employee account provisioning, departmental organizational unit assignment, account deactivation, configuration preservation, execution previews, performance measurement, and independent verification.

The remaining negative and confirmation tests must be completed before final project acceptance.

### 22. Next Planned Activities

1. Complete the offboarding development documentation checkpoint.
2. Update project requirements and acceptance criteria tracking.
3. Update the main repository README.
4. Validate repository changes.
5. Commit and push the offboarding development milestone to GitHub.
6. Deploy the prepared onboarding and offboarding error-handling datasets.
7. Conduct mixed-record employee onboarding testing.
8. Conduct mixed-record employee offboarding testing.
9. Validate previously disabled account handling.
10. Validate unauthorized organizational unit rejection.
11. Validate explicit confirmation and declined operation behavior.
12. Independently verify resulting employee account configurations.
13. Complete overall employee lifecycle acceptance testing.
14. Evaluate final project results against the established requirements.
15. Complete final implementation and evaluation documentation.

### Current Project Status

Development — Employee Lifecycle Automation

**Valid-Record Onboarding Milestone: Passed Following Recovery**

**Valid-Record Offboarding Milestone: Passed**

**Standard Measured Execution Performance: Passed**

**Final Standard Employee Accuracy: 100%**

**Mixed-Record and Additional Safety Testing: Pending**

**Overall Project Acceptance: Pending**


---


## November 29, 2026 — Final Functional Testing and Laboratory Validation

**SDLC Phase:** Testing

### 1. Implementation Objectives

- Validate mixed valid and invalid employee lifecycle requests.
- Verify continued processing following rejected or skipped requests.
- Validate execution previews and administrator confirmation safeguards.
- Independently verify valid employee account configurations.
- Confirm preservation of the benchmark employee population.
- Remove temporary safety testing objects and validate the final laboratory environment.
- Consolidate technical results for final project evaluation.

### 2. Initial Environment Validation

The standard offboarding development milestone was committed and synchronized with GitHub before final functional testing began.

| Repository Property | Result |
|---|---|
| Branch | main |
| Commit | fb915e4 |
| Working Tree | Clean |
| Remote Synchronization | Up to date with origin/main |

The ADWS, DNS, and NTDS services were confirmed running on DC01. All 18 benchmark employee accounts were retrieved and confirmed disabled. The original pre-offboarding configuration snapshot remained available.

### 3. Mixed-Record Dataset Deployment

The two previously prepared error-handling CSV datasets were deployed to the laboratory execution directory and imported using Windows PowerShell.

| Dataset | Records | Validation |
|---|---:|---|
| employees-onboarding-errors.csv | 5 | Imported successfully |
| employees-offboarding-errors.csv | 5 | Imported successfully |

The intentionally invalid records were retained to evaluate rejection, duplicate detection, identity matching, and continued processing. EMP022 was the valid employee request in both datasets.

### 4. Mixed-Record Onboarding Preview

The onboarding script was executed with WhatIf before live processing.

| Employee | Scenario | Expected | Actual |
|---|---|---|---|
| EMP019 | Invalid department | Rejected | Rejected |
| EMP020 | Missing username | Rejected | Rejected |
| EMP021 | Missing job title | Rejected | Rejected |
| EMP001 | Existing account | Skipped | Skipped |
| EMP022 | Valid new employee | Preview | Preview |

All five request outcomes matched expectations. No account creation was attempted. Execution completed in 0.88 seconds. Independent validation confirmed preservation of the expected benchmark population and enabled states.

### 5. Live Mixed-Record Onboarding

The onboarding script was executed without WhatIf after successful preview validation.

| Metric | Result |
|---|---:|
| Requests | 5 |
| Rejected | 3 |
| Skipped | 1 |
| Successful | 1 |
| Unexpected failures | 0 |
| Verification failures | 0 |
| Attempted account creations | 1 |
| Passed attribute checks | 11/11 |
| Employee accuracy | 100% |
| Attribute accuracy | 100% |
| Batch completion | 20% |
| Execution time | 18.97 seconds |

The 20% batch completion rate was expected because only one request represented a valid new account. All five outcomes matched expectations. The valid employee, Laura Anderson (EMP022, landerson), was created in the Sales organizational unit.

### 6. Independent Mixed-Record Onboarding Verification

The reusable onboarding verification script was used to evaluate the valid employee separately from the intentionally invalid records. All 11 configuration checks passed. The employee population increased from 18 to 19, with the original 18 benchmark accounts remaining disabled and the new employee enabled.

Population checks establish the tested identities, counts, and enabled states rather than preservation of every attribute of every existing account.

### 7. Mixed-Record Offboarding Preparation

A separate pre-offboarding configuration snapshot was captured for EMP022 while the account was enabled. Validation confirmed one snapshot account, employee ID EMP022, username landerson, and Enabled=True. The original benchmark snapshot remained available and was not overwritten.

### 8. Mixed-Record Offboarding Preview and Execution

| Scenario | Preview Result | Live Result |
|---|---|---|
| Nonexistent account | Rejected | Rejected |
| Missing username | Rejected | Rejected |
| Employee ID mismatch | Rejected | Rejected |
| Already-disabled account | Skipped | Skipped |
| Valid active employee | Preview | Success |

All five outcomes matched expectations in each execution. Independent preview validation confirmed preservation of the expected account population and enabled states. Live processing successfully disabled EMP022. No unexpected execution or verification failures were reported.

### 9. Independent Mixed-Record Offboarding Verification

The reusable offboarding verification script evaluated EMP022 against its separate pre-deactivation snapshot. All 15 defined configuration checks passed, including the disabled account state and preservation of the other checked properties.

Following execution, all 19 expected employee accounts remained present and disabled. The original and mixed-record configuration snapshots were retained locally.

### 10. Unauthorized Organizational Unit Safeguard

A temporary SafetyTesting organizational unit and fictional account (EMP023, safetytest) were established to evaluate the offboarding script's authorized OU restriction. The account had a valid IT department value but was located outside the authorized employee OUs.

During test preparation, an existing-account conflict and password policy errors were encountered. The existing temporary account was retained and successfully enabled using a compliant password before testing. No password was recorded in project documentation.

The live offboarding request was rejected because the account was outside the authorized organizational units. Independent verification confirmed that the account remained enabled and in its original location.

The safeguard is an application-level control, not an independently enforced Active Directory permissions boundary. Concurrent modifications and the later modification-stage OU recheck were not separately exercised.

### 11. Explicit Administrator Confirmation Testing

The temporary safety account was moved into the authorized IT organizational unit to isolate the confirmation behavior from the unauthorized OU restriction.

| Test | Administrator Decision | Expected Result | Observed Result |
|---|---|---|---|
| Offboarding EMP023 | No | Declined; account remains enabled | Passed |
| Onboarding EMP024 | No | Declined; account not created | Passed |

Independent verification confirmed the existing safety account remained enabled and the proposed onboarding account was not created. These tests establish the declined confirmation path; separate affirmative confirmation and Yes to All behavior were not specifically evaluated.

### 12. Final Laboratory Cleanup and Validation

The temporary safety account and SafetyTesting organizational unit were removed through separate administrative cleanup procedures. Permanent account deletion was not introduced into either lifecycle automation script.

| Validation | Final Result |
|---|---|
| Expected employee accounts | 19 |
| Enabled employee accounts | 0 |
| Disabled employee accounts | 19 |
| Temporary safety accounts | 0 |
| SafetyTesting OU | Removed |
| Required departmental OUs | Present |
| Original and mixed-record snapshots | Retained |
| ADWS, DNS, NTDS | Running |

The final environment retained the original manual and automated benchmark populations and the additional valid mixed-record employee. Service validation represents the observed state at the time of inspection rather than a guarantee of long-term availability.

### 13. Consolidated Functional Test Results

| Test | Expected Outcomes Achieved |
|---|---:|
| Mixed onboarding preview | 5/5 |
| Mixed onboarding live execution | 5/5 |
| Mixed offboarding preview | 5/5 |
| Mixed offboarding live execution | 5/5 |
| Unauthorized OU rejection | 1/1 |
| Offboarding confirmation decline | 1/1 |
| Onboarding confirmation decline | 1/1 |
| Total | 23/23 |

All 20 internal error-handling and safety acceptance criteria were recorded as passed. The 23 request outcomes include repeated preview and live requests and do not represent 23 unique employees or successful account modifications.

### 14. Consolidated Independent Accuracy Results

| Verification | Standard | Mixed Record | Final Total |
|---|---:|---:|---:|
| Automated onboarding employees | 9/9 | 1/1 | 10/10 |
| Automated offboarding employees | 9/9 | 1/1 | 10/10 |
| Onboarding configuration checks | 99/99 | 11/11 | 110/110 |
| Offboarding configuration checks | 135/135 | 15/15 | 150/150 |
| Combined configuration checks | 234/234 | 26/26 | 260/260 |

Final independently verified automated employee accuracy was 100% for both operations. The 260 checks represent configuration checks across onboarding and offboarding operations, not unique employee accounts.

The initial standard onboarding independent verification identified only eight of nine expected accounts despite the script reporting nine successful creations. The missing account was created during recovery and subsequently verified. The initial 8/9 result remains part of the project record and the underlying cause was not conclusively established.

### 15. Consolidated Performance Results

| Operation | Manual Time (Seconds) | Automated Execution (Seconds) | Measured Reduction |
|---|---:|---:|---:|
| Onboarding, including recovery execution | 1148.00 | 54.18 | 95.28% |
| Offboarding | 258.00 | 1.33 | 99.48% |
| Combined | 1406.00 | 55.51 | 96.05% |

The measured script execution duration was 1,350.49 seconds less than the recorded manual processing duration. These measurements exceed the numerical 50% reduction target, but the timing boundaries differ: manual timing included final verification, whereas automated timing excluded separate independent verification and recovery troubleshooting overhead. A strictly equivalent end-to-end reduction was not established.

Mixed-record and safety execution durations were excluded from the standard performance comparison. The original manual onboarding record accuracy of 88.89% is retained; the post-benchmark dataset revision does not retroactively eliminate the discrepancy.

### 16. Scope and Budget Assessment

The final functional tests evaluated existing requirements for input validation, identity matching, account accuracy, safe processing, and continued execution. Temporary safety objects were used only for testing and did not introduce new production functionality.

No additional automation features are required for the planned capstone implementation. Total direct additional project expenditure remains $0. The separately planned personal desktop purchase remains outside direct project expenditure, as documented in the November 28 hardware transition entry.

### 17. Technical Competencies Demonstrated

- PowerShell input validation and structured error handling.
- CSV-driven account lifecycle processing.
- Active Directory identity matching and organizational unit safeguards.
- WhatIf and administrator confirmation controls.
- Independent account configuration verification.
- Configuration snapshot management.
- Negative test design and execution.
- Controlled laboratory cleanup.
- Quantitative results analysis and technical documentation.

### 18. Supporting Evidence

Detailed test procedures and results are maintained in [Error-Handling Results](../testing/error-handling-results.md). Screenshot evidence is indexed in the [Automation Development Evidence Index](../screenshots/03-automation-development/README.md).

| Screenshot Range | Evidence |
|---|---|
| 26–30 | Mixed-record onboarding preview, execution, verification, and preservation |
| 31–35 | Mixed-record offboarding preview, execution, verification, and preservation |
| 36–38 | Unauthorized OU safeguard |
| 39–40 | Explicit offboarding confirmation decline |
| 41–42 | Explicit onboarding confirmation decline |
| 43 | Final laboratory environment validation |

| Evidence Category | Count |
|---|---:|
| Original infrastructure setup | 31 |
| Desktop infrastructure deployment | 17 |
| Automation development and testing | 43 |
| Manual performance baseline | 10 |
| Total | 101 |

The final inventory listed 43 automation development screenshots with nonzero file sizes and reported 101 total project screenshots. File inventory alone does not establish the accuracy of every screenshot's contents.

### 19. Remaining Evaluation Limitations

- Testing used a small fictional dataset in an isolated single-domain-controller laboratory.
- Enterprise-scale performance, concurrent directory changes, replication, and long-term stability were not established.
- Offboarding verification covers selected properties, direct group memberships, and password last-set timestamps rather than every attribute, effective membership, or password contents.
- Account deactivation does not establish immediate termination of existing authenticated sessions.
- The OU restriction is not an Active Directory permissions boundary.
- The initial onboarding discrepancy was recovered, but its root cause remains unknown.
- Manual and automated performance measurements have different timing boundaries.

These limitations will be retained in the final project evaluation and academic report.

### 20. Milestone Outcome and Next Activities

Technical implementation and planned functional testing are complete. The final test results demonstrate successful account provisioning, departmental placement, account deactivation, error handling, execution previews, declined confirmation handling, and independent verification within the defined laboratory scope.

Remaining activities:

1. Complete project requirements and acceptance criteria documentation.
2. Update the root repository README.
3. Validate, commit, and push the final technical documentation checkpoint.
4. Evaluate the results against the original project objectives and acceptance criteria.
5. Complete the Task 3 academic report and supporting artifacts.

### Current Project Status

**Technical Implementation: Complete**

**Planned Functional and Safety Testing: Passed**

**Final Independent Automated Employee Accuracy: 100%**

**Measured Script Execution Time Reduction: 96.05% (timing limitations apply)**

**Overall Project Acceptance and Academic Report: Pending Final Evaluation**

---

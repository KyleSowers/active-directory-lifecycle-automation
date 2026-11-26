# Implementation Journal


## Purpose

This journal documents the implementation of the Active Directory Lifecycle Automation project throughout the Systems Development Life Cycle (SDLC).

Entries will record technical activities, implementation decisions, challenges, resolutions, and validation results.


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

**SDLC Phase:** Infrastructure Setup (Development)


### Activities Completed

- Installed Oracle VirtualBox on the HP virtualization host.
- Successfully launched VirtualBox Manager.
- Verified the installed software version.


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


### Validation Results

- VirtualBox installation: Passed
- VirtualBox Manager launch: Passed
- Software version verification: Passed
- Virtual machine creation: Pending
- Guest operating system installation: Pending


### Additional Implementation Cost

$0 to date.


### Nest Steps

- Download Windows Server 2022 Evaluation installation media.
- Create the Windows Server virtual machine.
- Configure virtual hardware and networking.
- Install and validate the guest operating system.


---

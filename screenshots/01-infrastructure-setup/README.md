# Infrastructure Setup Evidence

## Purpose

This directory contains supporting visual evidence of the infrastructure provisioning, configuration, troubleshooting, and validation activities performed during the Active Directory Lifecycle Automation project.

## Implementation Period

November 26–27, 2026

## Infrastructure Overview

| Component | Configuration |
|---|---|
| Physical Host | HP Laptop |
| Host Operating System | Windows 11 Home 25H2 |
| Host Processor | Intel Core i3-1125G4 |
| Host Memory | 8 GB DDR4 |
| Hypervisor | Oracle VirtualBox 7.2.22 |
| Virtual Machine Name | DC01 |
| Guest Operating System | Windows Server 2022 Standard Evaluation |
| Installation Type | Desktop Experience |
| Virtual CPUs | 2 |
| Initial Virtual Memory | 4096 MB |
| Revised Virtual Memory | 3072 MB |
| Virtual Storage | 80 GB |
| Storage Format | Dynamically Allocated VDI |
| Initial Network Configuration | NAT |
| Additional Implementation Cost | $0 |

## Evidence Index

### 1. Virtualization and Storage Provisioning

| ID | Supporting Evidence | Technical Activity |
|---|---|---|
| 01 | [VirtualBox Installation](01-virtualbox-installation.png) | Verified successful installation and accessibility of VirtualBox Manager. |
| 02 | [Virtual Machine Configuration](02-virtual-machine-configuration.png) | Established the initial virtual hardware and operating system configuration. |
| 03 | [Virtual Machine Creation](03-virtual-machine-created.png) | Verified successful virtual machine provisioning. |
| 04 | [Virtual Disk Validation](04-virtual-disk-validation.png) | Used VBoxManage commands to validate disk capacity, storage format, and dynamic allocation. |

### 2. Host Resource Optimization

| ID | Supporting Evidence | Technical Activity |
|---|---|---|
| 05 | [Host Memory Baseline](05-host-memory-baseline.png) | Identified initial host memory utilization of 81%. |
| 06 | [Host Memory Optimization](06-host-memory-optimization.png) | Observed an initial reduction in memory utilization to 63%. |
| 07 | [Host Memory Assessment](07-host-memory-assessment.png) | Evaluated physical memory availability, compression, and committed memory. |
| 08 | [Startup Applications Baseline](08-startup-applications-baseline.png) | Reviewed the original startup application configuration. |
| 09 | [Startup Applications Optimized](09-startup-applications-optimized.png) | Disabled six nonessential startup applications. |
| 10 | [Host Memory Reassessment](10-host-memory-reassessment.png) | Validated improved physical memory availability following optimization. |

### 3. Virtual Hardware Configuration and Startup

| ID | Supporting Evidence | Technical Activity |
|---|---|---|
| 11 | [Virtual Machine Memory Adjustment](11-virtual-machine-memory-adjustment.png) | Reduced virtual memory allocation from 4096 MB to 3072 MB. |
| 12 | [Pre-Start Host Memory Validation](12-pre-start-host-memory-validation.png) | Evaluated available host resources before starting the virtual machine. |
| 13 | [Pre-Start Memory Reassessment](13-pre-start-memory-reassessment.png) | Confirmed 3.2 GB of available physical memory before controlled startup. |
| 14 | [Virtual Machine Initial Boot](14-virtual-machine-initial-boot.png) | Verified successful boot from Windows Server installation media. |
| 15 | [Host Memory Under Load](15-host-memory-under-load.png) | Monitored physical host resource utilization while the virtual machine was running. |

### 4. Windows Server Deployment

| ID | Supporting Evidence | Technical Activity |
|---|---|---|
| 16 | [Windows Server Edition Selection](16-windows-server-edition-selection.png) | Selected Windows Server 2022 Standard Evaluation with Desktop Experience. |
| 17 | [Windows Server Disk Selection](17-windows-server-disk-selection.png) | Selected the provisioned 80 GB virtual disk for installation. |
| 20 | [Windows Server First Login](20-windows-server-first-login.png) | Verified successful access to the installed operating system and Server Manager. |
| 21 | [Host Memory Post-Installation](21-host-memory-post-installation.png) | Evaluated host resource consumption following operating system installation. |

### 5. Server Health and Configuration Validation

| ID | Supporting Evidence | Technical Activity |
|---|---|---|
| 22 | [Server Service Health Assessment](22-server-service-health-assessment.png) | Investigated two stopped Windows Server services reported by Server Manager. |
| 23 | [Windows Server Configuration Validation](23-windows-server-configuration-validation.png) | Used PowerShell to validate operating system and virtual hardware specifications. |
| 24 | [Kernel-Power Event Assessment](24-kernel-power-event-assessment.png) | Investigated historical unexpected shutdown events using Windows system event records. |

## Infrastructure Optimization Results

| Performance Metric | Before Optimization | After Optimization | Observed Improvement |
|---|---|---|---|
| Physical Memory in Use | 5.9 GB | 4.5 GB | 23.7% reduction |
| Available Physical Memory | 1.7 GB | 3.1 GB | 82.4% increase |
| Compressed Memory | 329 MB | 53.7 MB | 83.7% reduction |
| Committed Memory | 6.5 GB | 4.6 GB | 29.2% reduction |
| Virtual Memory Allocation | 4096 MB | 3072 MB | 25% reduction |

These measurements represent point-in-time observations rather than sustained performance benchmarks.

## Infrastructure Validation Results

| Validation Activity | Status |
|---|---|
| VirtualBox Installation | Passed |
| Virtual Machine Provisioning | Passed |
| Dynamic Virtual Disk Allocation | Passed |
| Host Memory Optimization | Passed |
| Virtual Hardware Configuration | Passed |
| Controlled Virtual Machine Startup | Passed |
| Windows Server Installation | Passed |
| Administrator Login | Passed |
| Server Manager Accessibility | Passed |
| PowerShell Availability | Passed |
| Operating System Configuration Validation | Passed |
| Initial Service Health Assessment | In Progress |
| Critical System Event Investigation | In Progress |
| Sustained Guest Performance | Pending |
| Final Network Isolation | Pending |
| Active Directory and DNS Deployment | Pending |

## Technical Competencies Demonstrated

- Infrastructure provisioning and virtualization
- Windows Server installation and administration
- Command-line infrastructure management
- PowerShell system configuration validation
- Virtual storage provisioning
- Infrastructure capacity planning
- System resource monitoring
- Performance optimization
- Configuration and change management
- Windows service investigation
- System event analysis and troubleshooting
- Information security and evidence sanitization
- Technical documentation and version control

## Identified Limitations

The physical host contains 8 GB of installed memory, which limits the resources available for virtualization.

Following Windows Server installation, host memory utilization reached 87%, with approximately 993 MB of available physical memory and 1.3 GB of compressed memory.

Resource consumption will continue to be monitored throughout Active Directory deployment and automation testing.

Historical Kernel-Power Event ID 41 and Event ID 6008 entries were identified during the initial server health assessment. The underlying cause of the initial unexpected shutdown remains unconfirmed.

Graceful operating system shutdown and restart procedures will be used during routine administration.

## Evidence Integrity

All 22 screenshots were reviewed for visible sensitive information before publication.

Personal identifiers and unnecessary unique identifiers were redacted where appropriate. Original screenshots are retained locally.

Screenshot numbers 18 and 19 are intentionally unused because the corresponding installation activities were not captured.

Evidence reflects actual implementation activities and observed system conditions. Unresolved issues and pending validation activities are documented rather than represented as completed.

## Additional Implementation Cost

$0 to date.

## Related Documentation

- [Implementation Journal](../../docs/implementation-journal.md)
- [Project Requirements](../../docs/project-requirements.md)
- [Project Overview](../../README.md)


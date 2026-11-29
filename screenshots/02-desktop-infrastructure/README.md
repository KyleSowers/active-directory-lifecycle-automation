# Desktop Infrastructure Evidence

## Purpose

This directory contains supporting implementation evidence documenting the transition from the original HP laptop to a desktop workstation and the successful deployment of a Windows Server 2022 Active Directory environment.

The infrastructure provides the foundation for PowerShell-based employee onboarding and offboarding automation.

## Hardware Baseline

| Component | Specification |
|---|---|
| System Model | GamingPC |
| Processor | Intel Core Ultra 5 225F |
| Architecture | x64 |
| Physical Cores | 10 |
| Logical Processors | 10 |
| Base Clock Speed | 3.30 GHz |
| Physical Memory | 16 GB DDR5 |
| Memory Speed | 5600 MT/s |
| Memory Slots Used | 1 of 4 |
| Storage | 1 TB NVMe SSD |
| Storage Model | ADATA LEGEND 860 |
| Operating System | Windows 11 Home |
| Hardware Virtualization | Enabled |

## Validated Virtual Machine Configuration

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
| Virtual Disk Capacity | 100 GB |
| Virtual Disk Format | VDI |
| Storage Allocation | Dynamic |
| Graphics Controller | VBoxSVGA |
| Video Memory | 128 MB |
| Guest Additions | Installed |
| Clipboard Sharing | Host to Guest |
| Shared Folders | None |

## Validated Network Configuration

| Component | Configuration |
|---|---|
| Hostname | DC01 |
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

## Validated Active Directory Configuration

| Component | Configuration |
|---|---|
| Forest Root Domain | corp.example.test |
| NetBIOS Domain Name | CORP |
| Domain Controller | DC01 |
| Fully Qualified Domain Name | DC01.corp.example.test |
| Forest Functional Level | Windows Server 2016 |
| Domain Functional Level | Windows Server 2016 |
| Global Catalog | Enabled |
| Read-Only Domain Controller | No |
| DNS Server | Installed and Running |
| AD-Integrated DNS | Enabled |
| Active Directory PowerShell Module | Operational |
| Active Directory Users and Computers | Operational |
| Departmental Organizational Units | IT, HR, Sales |
| Departmental OU Deletion Protection | Enabled |

## Evidence Index

| Screenshot | Description |
|---|---|
| [01-desktop-hardware-validation.png](01-desktop-hardware-validation.png) | PowerShell hardware, operating system, and storage assessment. |
| [02-desktop-cpu-virtualization-validation.png](02-desktop-cpu-virtualization-validation.png) | Processor specifications and hardware virtualization verification. |
| [03-desktop-memory-validation.png](03-desktop-memory-validation.png) | Physical memory capacity, configuration, and initial resource availability. |
| [04-desktop-virtualbox-installation.png](04-desktop-virtualbox-installation.png) | VirtualBox installation and command-line version verification. |
| [05-desktop-virtual-machine-configuration.png](05-desktop-virtual-machine-configuration.png) | Initial virtual machine configuration and resource allocation. |
| [06-desktop-virtual-machine-created.png](06-desktop-virtual-machine-created.png) | Successful virtual machine creation and hardware configuration. |
| [07-desktop-virtual-disk-validation.png](07-desktop-virtual-disk-validation.png) | Dynamic virtual disk allocation, capacity, and storage format verification. |
| [08-desktop-windows-server-validation.png](08-desktop-windows-server-validation.png) | Windows Server installation, operating system edition, and guest resource validation. |
| [09-desktop-hostname-and-network-validation.png](09-desktop-hostname-and-network-validation.png) | Server hostname and initial network adapter validation. |
| [10-desktop-isolated-network-configuration.png](10-desktop-isolated-network-configuration.png) | VirtualBox internal network configuration and isolation settings. |
| [11-desktop-static-ip-and-dns-validation.png](11-desktop-static-ip-and-dns-validation.png) | Static IPv4 addressing, DNS client configuration, and disabled DHCP verification. |
| [12-desktop-active-directory-role-installation.png](12-desktop-active-directory-role-installation.png) | Active Directory Domain Services and associated management tools installation. |
| [13-desktop-active-directory-domain-validation.png](13-desktop-active-directory-domain-validation.png) | Active Directory forest, domain, functional levels, and domain controller verification. |
| [14-desktop-dns-server-validation.png](14-desktop-dns-server-validation.png) | DNS role, service, zones, hostname resolution, and LDAP service discovery validation. |
| [15-desktop-domain-controller-health-validation.png](15-desktop-domain-controller-health-validation.png) | Essential services, SYSVOL and NETLOGON shares, and targeted domain controller diagnostics. |
| [16-desktop-organizational-unit-validation.png](16-desktop-organizational-unit-validation.png) | Departmental organizational unit creation, distinguished names, and accidental deletion protection. |
| [17-desktop-active-directory-ou-structure.png](17-desktop-active-directory-ou-structure.png) | Graphical verification of the departmental organizational structure using Active Directory Users and Computers. |

## Infrastructure Validation Summary

| Validation Activity | Result |
|---|---|
| Desktop Hardware Assessment | Passed |
| Hardware Virtualization | Passed |
| VirtualBox Installation | Passed |
| Virtual Machine Provisioning | Passed |
| Dynamic Virtual Disk Allocation | Passed |
| Windows Server Installation | Passed |
| Guest Resource Configuration | Passed |
| Guest Additions and Clipboard Integration | Passed |
| Server Hostname Configuration | Passed |
| Isolated Network Configuration | Passed |
| Static IPv4 Configuration | Passed |
| DNS Client Configuration | Passed |
| Active Directory Role Installation | Passed |
| Domain Controller Promotion | Passed |
| Forest and Domain Configuration | Passed |
| DNS Server Functionality | Passed |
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
| Active Directory PowerShell Administration | Passed |
| Graphical Active Directory Administration | Passed |

## Implementation Status

**Infrastructure Deployment:** Complete

**Infrastructure Functional Validation:** Passed

**Last Updated:** November 28, 2026

The Windows Server 2022 virtual machine has been successfully deployed and promoted to a writable Active Directory domain controller.

The isolated CorpLab network, static IPv4 configuration, DNS services, Active Directory management tools, and departmental organizational units have been configured and validated.

All targeted infrastructure diagnostic tests passed.

Guest Additions and host-to-guest clipboard functionality were verified through direct operational testing.

Long-term infrastructure stability and employee lifecycle automation performance have not yet been formally evaluated.

The environment is ready for employee dataset development, manual workflow baseline testing, PowerShell automation development, and subsequent performance evaluation.

Previous infrastructure implementation evidence is retained in the original infrastructure setup directory.

## Project Cost

The desktop workstation was acquired as part of a separately planned personal hardware upgrade and was not purchased specifically for the capstone project.

Total direct additional project implementation cost remains $0.

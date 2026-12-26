# Cloud Techniques

Step-by-step cloud labs by Shawn Thomas, on AWS, Azure, Active Directory and ServiceNow. Each folder opens on its guide, and most have a video.

## Before you start

- **Use your own accounts,** and made-up names and data.
- **Watch the cost.** Cloud machines are billed until you stop or delete them. Logging out is not enough. Each guide ends with how to clean up.
- **Test only what you own,** or have written permission to test.
- **These are learning labs,** not production designs.

## The labs

| Lab | What you build | Where |
|---|---|---|
| [001](Labs/001-aws-ec2-launch-windows-vm-rdp) | A Windows machine you reach by Remote Desktop | AWS |
| [002](Labs/002-aws-ec2-configure-active-directory-adds) | An Active Directory domain with a first user | AWS, Windows Server |
| [005](Labs/005-servicenow-provision-tickets-powershell) | A PowerShell script that creates help desk tickets | ServiceNow |
| [007](Labs/007-how-to-host-a-static-website) | A static website with no server | Azure |
| [008](Labs/008-setting-up-a-virtual-machine-and-running-tenable-vulnerability-scans-in-azure) | A Windows machine, scanned for weaknesses with Tenable | Azure |
| [009](Labs/009-running-vulnerability-scans-on-a-Linux-virtual-machine) | A Linux machine, scanned for weaknesses with Tenable | Azure |
| [010](Labs/010-setting-up-a-2-tier-architecture-in-azure) | A web server and a private database server in separate subnets | Azure |

Not written yet: [003](Labs/003-active-directory-create-users-ous-groups) (Active Directory users and groups), [004](Labs/004-aws-ec2-lost-key-pair-recovery) (a lost EC2 key pair) and [006](Labs/006-active-directory-provision-users-powershell) (adding users in bulk).

More security and identity labs are in [CyberRange](https://github.com/madebyshawnx/CyberRange).

# How To Configure Active Directory

A beginner-friendly lab that installs and configures Active Directory Domain Services (AD DS) on a Windows Server virtual machine, then performs basic user administration in Active Directory.

## Watch me build this lab
https://www.loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4

**What this video shows:** Installing AD DS, promoting a server to a Domain Controller, and creating a test user in Active Directory Users and Computers.

---

**You need:** the Windows server from [lab 001](../001-aws-ec2-launch-windows-vm-rdp/README.md).

## Objective
Stand up a simple Active Directory domain on a Windows Server VM and validate it by managing directory objects.

---

## Skills Practiced
- Installing Windows Server roles and features
- Configuring Active Directory Domain Services (AD DS)
- Promoting a server to a Domain Controller
- Creating a new forest and domain (example: school.local)
- Navigating Active Directory Users and Computers (ADUC)
- Creating and managing users in Active Directory
- Understanding Organizational Units (OUs) at a high level
- Reconnecting to a server after role installation/reboot

---

## Tools Used
- Windows Server virtual machine
- Server Manager
- Active Directory Domain Services (AD DS)
- Active Directory Users and Computers (ADUC)
- Remote Desktop (RDP)

---

## Steps Performed
**1. Access Server Manager** [0:01](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=1)

![Windows Server desktop with the pointer on the Start button](artifacts/2.jpg)

- Open the Server Manager on your virtual machine.
- Look for the option to add roles and features.

**2. Add Active Directory Domain Services** [0:11](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=11)

- Click 'Next' through the initial prompts.
- Select 'Active Directory Domain Services' and click 'Add Features'.
- Keep clicking 'Next', then click 'Install' and wait until it finishes.

**3. Promote Server to Domain Controller** [1:08](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=68)

![Active Directory setup wizard on its first page, Deployment Configuration, over Server Manager](artifacts/3.jpg)

- After installation, click the flag in Server Manager and choose 'Promote this server to a domain controller'.
- On the first page, choose **Add a new forest**. The wizard starts on a different option.
- Enter a root domain name (e.g., 'school.local').
- Set a **Directory Services Restore Mode (DSRM)** password and keep it somewhere safe. It is only for repairing the directory. It is not the password you sign in with.

**4. Complete Installation** [2:21](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=141)

![Active Directory setup wizard on the Installation page, with progress just starting](artifacts/4.jpg)

- Click 'Install' to begin the installation process.
- The server restarts and ends your session. Wait a few minutes before you reconnect.
- Sign in as the domain administrator (e.g., 'SCHOOL\Administrator') with the **same Administrator password you used before**, not the DSRM password.

**5. Access Active Directory Users and Computers** [3:52](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=232)

![Active Directory Users and Computers open on the Users folder, showing the built-in accounts and groups](artifacts/6.jpg)

- After logging back in, search for 'Active Directory Users and Computers'.
- Open the application to manage users and groups.

**6. Create a New User** [4:48](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=288)

![Active Directory Users and Computers with the new example user John Doe highlighted in the Users folder](artifacts/7.jpg)

- Right-click on the desired organizational unit (OU) or domain.
- Select 'New' &gt; 'User'.
- Enter the user's name (e.g., 'John Doe') and login name (e.g., 'JohnDoe256').
- Set a password and configure any additional settings. Use made-up names in a lab.

**7. Create Organizational Units (Optional)** [6:01](https://loom.com/share/3edd30f8c1a948e2b4d482b8c217c1c4?t=361)

- Consider creating OUs for different departments (e.g., HR, Finance).
- This helps manage users with different account settings.

---

## Clean up

This server is the one from the EC2 lab, and it is billed while it runs. Stop it between sessions. When you are finished, terminate it as described in [lab 001](../001-aws-ec2-launch-windows-vm-rdp/README.md#clean-up).

---

## Outcome
Active Directory was successfully installed and configured on the VM, and basic administration was validated by creating and viewing directory objects in ADUC.

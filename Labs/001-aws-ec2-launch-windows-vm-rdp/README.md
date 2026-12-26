# How To Create A Virtual Machine In AWS

A beginner-friendly lab that walks through launching a Windows virtual machine in AWS and connecting to it with Remote Desktop (RDP).

## Objective
Create and connect to a Windows virtual machine on AWS (EC2) so you have a working remote server environment for follow-on labs.

---

## Skills Practiced
- AWS EC2 instance provisioning
- Instance sizing and free-tier awareness
- Key pair creation and secure handling
- Basic networking/security review for remote access
- Instance health checks and status monitoring
- Windows password retrieval and decryption
- Remote Desktop (RDP) connectivity
- Cost-control habits (stopping or terminating the machine when it is not in use)

---

## Tools Used
- AWS Management Console
- Amazon EC2
- Windows Server EC2 instance (example: Windows)
- Key pair file (PEM)
- Remote Desktop client (RDP)

---

## Steps Performed
## Creating a Virtual Machine in AWS

### Objective

This SOP outlines the steps to create and connect to a virtual machine in AWS, ensuring team members can execute the process efficiently.

### Key Steps

**Step 1: Access AWS and Launch Instances**

![AWS sign-in page with empty boxes for account ID, IAM username and password](artifacts/1.jpg)

- Go to the AWS console using your email.
- Wait for the console to load.


**Step 2: Configure the Virtual Machine**
![EC2 Instances page listing two virtual machines, with the Launch instances button at the top right](artifacts/2.jpg)
- Click on 'Launch Instances' to start creating a new virtual machine.
- Name your server (e.g., 'my server').
- Select the type of virtual machine (choose Windows).

**Step 3: Create a Key Pair**
![Instance type list open on the EC2 launch page, with the free tier m7i-flex.large option highlighted](artifacts/3.jpg)

- Choose the instance type based on your needs.
- For free tier, select the highest option available (e.g., 2 CPU, 8 GB memory). Pick only one marked **Free tier eligible**. On newer accounts it uses up your credit.
- Select 'Create Key Pair'.
- Name your key pair (e.g., 'my server key').
- Download and save the key pair securely.


**Step 4: Configure Network Settings**
![EC2 launch page with a key pair chosen, its file downloaded, and the default network settings shown](artifacts/4.jpg)

- Under **Network settings**, find **Allow RDP traffic from** and change **Anywhere** to **My IP**. The default lets anyone on the internet try to sign in to your machine.
- Click 'Launch Instance'.

**Step 5: Monitor Instance Initialization**
![EC2 Instances page with the new server running and its status check still initializing](artifacts/5.jpg)

- Wait for the instance to initialize.
- Check that all status checks pass.

**Step 6: Start the Instance**
![EC2 Instances page with a stopped server selected and the Instance state menu above the list](artifacts/6.jpg)

- A new instance starts by itself. You only need this step if you stopped it earlier.
- Select your instance, then click 'Instance State' and 'Start Instance'.

**Step 7: Connect to the Instance**
![EC2 Connect page on the SSM Session Manager tab, with the RDP client tab beside it](artifacts/7.jpg)

- Click on 'Connect'.
- Use RDP client to connect.

**Step 8: Retrieve Password**
![RDP client tab with the Download remote desktop file button and the Get password link](artifacts/8.jpg)
- Click 'Get Password'. It can take a few minutes before the password is ready.
- Upload your private key to decrypt the password.

**Step 9: Download Remote Desktop File**

- Download the remote desktop file.
- Open the file and enter the decrypted password.


**Step 10: Access the Virtual Machine**
![Windows Server desktop open in a Remote Desktop session](artifacts/10.jpg)
- Once connected, you can set up applications like Active Directory.

### Cautionary Notes

- Always save your key pair securely; losing it may prevent access to your virtual machine.
- Logging out does not stop the charges. The machine runs, and is billed, until you stop or terminate it. See "Clean up" below.
- If your own internet address changes, update the RDP rule in the security group to **My IP** again. Don't open it to everyone.

### Tips for Efficiency

- Familiarize yourself with the AWS interface to speed up the process.
- Keep a record of your key pairs and instance names for easy reference.


---

## Clean up

1. **Taking a break:** select the instance, then 'Instance State' > 'Stop instance'. The compute charge stops, but its disk is still billed.
2. **Finished with it:** 'Instance State' > 'Terminate instance'. This deletes the machine for good, and by default its main disk too.
3. Open **Volumes** and **Elastic IPs** in the EC2 menu, and delete or release anything left from this lab.
4. Check **Billing and Cost Management** a day later to be sure that nothing is still running.

---

## Outcome
A Windows EC2 virtual machine was successfully launched and accessed via RDP using a decrypted administrator password, providing a ready server environment for additional lab work.

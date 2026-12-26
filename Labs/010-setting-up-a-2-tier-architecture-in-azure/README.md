# Azure Two-Tier Architecture Lab

This lab demonstrates how to design and deploy a basic two-tier
architecture in Microsoft Azure using separate web and database virtual
machines.

## Watch me build this lab

https://www.loom.com/share/63c748cf2a134119882dd8af1c4bd4aa

**What this video shows:** Building a two-tier architecture in Azure with
separate subnets and virtual machines, and adding a first inbound rule
for the database tier. Steps 12 and 13 below, which close the database
tier to everything else, were written later and aren't in the video.

------------------------------------------------------------------------

## Objective

To deploy and configure a basic two-tier architecture in Azure that
separates a web server from a backend database server using proper
networking and security controls.

------------------------------------------------------------------------

## Skills Practiced

-   Designing cloud network architecture
-   Creating and configuring Virtual Networks (VNets)
-   Subnet segmentation and IP address planning
-   Deploying Azure Virtual Machines
-   Configuring Network Security Groups (NSGs)
-   Securing inter-tier communication
-   Validating connectivity between tiers
-   Understanding public vs private access design

------------------------------------------------------------------------

## Tools Used

-   Microsoft Azure Portal
-   Azure Virtual Network (VNet)
-   Azure Virtual Machines
-   Network Security Groups (NSGs)
-   Public IP Address
-   Remote access tools (RDP or SSH)

------------------------------------------------------------------------

## Steps Performed
## Setting Up a Two-Tier Architecture in Azure

**1. Introduction to Two-Tier Architecture** [0:02](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=2)
![Whiteboard diagram of the two-tier design: public application server and private database server in separate subnets](artifacts/2.jpg)

- Overview of the lab's purpose: setting up a two-tier architecture in Azure.
- Explanation of components: 
  - Resource Group: Manages resources.
  - Virtual Network: Contains two subnets for application and database servers.

**2. Logging into Azure** [1:03](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=63)
![Azure portal Create a resource page listing popular services and marketplace products](artifacts/1.jpg)


- Ensure you have an Azure account.
- Log into the Azure portal.

**3. Creating a Resource Group** [1:15](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=75)
![Azure portal Create a resource page with the pointer on the menu button at the top left](artifacts/3.jpg)


- Click on 'Create Resource'.
- Create a new resource group (e.g., RG Lab O3).
- Follow naming conventions.

**4. Creating a Virtual Network** [1:35](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=95)
![Create virtual network form on the Basics tab, with resource group, name and region boxes](artifacts/4.jpg)


- Create a virtual network within the resource group.
- Name the virtual network (e.g., The Nets).
- Configure security settings (encryption options).

**5. Creating Subnets** [2:31](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=151)
![Overview page of the finished virtual network, showing its address space and two subnets](artifacts/6.jpg)


- Split the virtual network into two subnets: 
  - Web Subnet (e.g., S-net Web).
  - Database Subnet (e.g., S-net DB).
- Give each subnet its own range (e.g., 10.0.0.0/24 for web and 10.0.1.0/24 for the database). Write down which is which: step 11 needs the web one.

**6. Creating Virtual Machines** [5:27](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=327)
![Virtual machines page in the Azure portal, still loading](artifacts/8.jpg)


- Navigate to 'Virtual Machines' and click 'Create'.
- Create the first VM (Application Server): 
  - Name it (e.g., VM Web O3).
  - Choose Linux instance (e.g., Ubuntu).
  - Under **Size**, choose a small one (e.g., B1s or B2s). The suggested size can cost over $100 a month.
  - Configure SSH key pair, and keep the private key safe.

**7. Configuring VM Settings** [7:23](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=443)
![Create a virtual machine form on the Disks tab, with disk size, disk type and estimated costs](artifacts/7.jpg)


- Set disk type to Standard SSD.
- Select the virtual network and subnet (Web Subnet).
- Enable public IP for the application server.
- Under **Network security group**, allow SSH only from **My IP address**, not from anywhere.

**8. Creating the Second Virtual Machine** [9:35](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=575)
![Overview page of the running database server virtual machine, with a private address and no public one](artifacts/9.jpg)


- Repeat the process to create the second VM (Database Server): 
  - Name it (e.g., VM DB O3).
  - Choose Linux instance.
  - Select the same virtual network, but the **Database Subnet** (e.g., S-net DB).
  - Set it to private (no public IP).

**9. Connecting to the Application Server** [12:18](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=738)
- Connect to the first VM (Application Server) using SSH, from the folder that holds your key:

  ```bash
  ssh -i your-key.pem your-username@<public address>
  ```

**10. Testing Connectivity to Database Server** [14:20](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=860)
![Whiteboard diagram zoomed in on traffic going from the application server to the database server](artifacts/10.jpg)


- From the application server, ping the database server: `ping -c 4 <database private address>`. The picture shows the path being tested, not the result.
- It works before you add any rule, because Azure lets every machine in a virtual network reach the others by default. So a working ping doesn't show that the database is protected.

**11. Configuring Network Security Group (NSG)** [16:14](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=974)
![Network settings of the database server in Azure, with its security group and the Create port rule button](artifacts/12.jpg)


- Navigate to the NSG settings for the database server.
- Create a new inbound security rule to allow traffic from the application server:

  | Setting | Value |
  |---|---|
  | Source | IP Addresses: the web subnet's range (e.g., 10.0.0.0/24). Check yours on the virtual network's Subnets page |
  | Destination port | Only the port that the database uses (e.g., 3306 for MySQL), and 22 if you manage it over SSH |
  | Protocol | TCP |
  | Action | Allow |
  | Priority | 100 |

- An allow rule by itself closes nothing. Step 12 does that.

**12. Close the Database Tier to Everything Else**

*Added in December 2026. Not in the video, and there is no picture.*

- In the same security group, add a second inbound rule:

  | Setting | Value |
  |---|---|
  | Source | Service Tag: VirtualNetwork |
  | Destination port | * |
  | Protocol | Any |
  | Action | Deny |
  | Priority | 200 |

- The lower number wins, so the web tier's rule at 100 still lets it in. The rule at 200 stops every other machine in the network. It also comes before Azure's built-in rule that would let them through.
- Attach the group to the **database subnet**, not only to the one machine, so that a second database machine is covered too.

**13. Check Both Sides**

*Added in December 2026. Not in the video, and there is no picture.*

- From the web server, try an allowed port. This should connect, as long as something is listening on it:

  ```bash
  nc -vz -w 5 <database private address> 22
  ```

- From the web server, try a port you didn't allow, such as 8080. This should time out.
- From a small test machine in a third subnet, try the allowed port. This should time out too. It is the check that shows only the web tier can get in. Create that subnet and machine only for this check, and delete them afterwards.
- Ping now fails from the web server too, because only the ports you listed are allowed. That is expected.
- A quick "connection refused" is not the rule at work. It means that you reached the machine and nothing was listening.

**14. Conclusion** [19:01](https://loom.com/share/63c748cf2a134119882dd8af1c4bd4aa?t=1141)
![Whiteboard diagram of the full design: subscription, resource group, virtual network, two subnets and two servers](artifacts/11.jpg)


- Summary of the lab: 
  - Created a resource group, virtual network, and two VMs in separate subnets.
  - Tested the path from the application server to the database server.
  - If you also did steps 12 and 13: closed the database tier to everything except the web tier, and checked it.


------------------------------------------------------------------------

## Clean up

Delete the resource group from step 3. That removes both machines, their
disks, the public address and the network. Machines are billed while they
run, and disks and public addresses even when the machines are off.

------------------------------------------------------------------------

## Outcome

The recording deploys a two-tier network in Azure: a web server with a
public address, and a database server with only a private one, in separate
subnets. With steps 12 and 13, only the web tier can reach the database
tier. This is a learning design. For real data, also plan for encryption,
backups, monitoring and a managed database.

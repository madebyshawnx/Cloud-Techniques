# Hosting a Static Website on Azure (Blob Storage)

This lab demonstrates how to host a simple static website using Azure Storage and Blob Service.

## Watch me build this lab
https://www.loom.com/share/95c44fe345c64003a5e720a0336ec0ba

**What this video shows:** Creating an Azure Storage Account, enabling static website hosting, uploading HTML files, and accessing the live endpoint.

---

## Objective
Deploy and host a static HTML website using Azure Blob Storage without provisioning a traditional web server.

---

## Skills Practiced
- Creating and configuring Azure resources  
- Deploying and managing Azure Storage Accounts  
- Enabling static website hosting in Azure  
- Uploading files to Blob Storage  
- Working with storage endpoints and URLs  
- Troubleshooting web hosting errors  

---

## Tools Used
- Microsoft Azure Portal  
- Azure Storage Account  
- Azure Blob Storage  
- Static Website Hosting (Azure feature)  
- Web browser for endpoint testing  
- Two sample pages, in the [docs](docs) folder: [index.html](docs/index.html) and [404.html](docs/404.html)

---

## Steps Performed

## Hosting a Static Website on Azure

### Objective

This SOP outlines the steps to host a static website using Azure's Blob Storage service.

### Key Steps

**Step 1: Create a Resource** [0:13](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=13)

![Azure portal opening the Create a resource form for a storage account, still loading](artifacts/2.jpg)

- Log in to your Azure account.
- Navigate to the 'Create a resource' section.
- Select 'Storage account' to create a new storage account.

**Step 2: Configure Storage Account** [0:40](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=40)
- Name your storage account (ensure it is unique).
- Select the region closest to your location (e.g., East US).
- Keep the preferred storage type as 'Standard'.
- Leave all other settings as default and click 'Review + create'.

**Step 3: Create the Storage Account** [1:41](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=101)
![Create a storage account page on the Review + create tab, with validation in progress](artifacts/3.jpg)

- Click 'Create' to deploy the storage account.
- Wait for the deployment to complete.

**Step 4: Enable Static Website Hosting** [2:30](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=150)
![Storage account menu open at Data management, with Static website selected and the page loading](artifacts/4.jpg)

- Go to 'Data Management' in your storage account.
- Select 'Static Website'.
- Enable static website hosting.

**Step 5: Configure Index and Error Documents** [3:00](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=180)
![Static website page switched to Enabled, with empty boxes for the index and error documents](artifacts/5.jpg)

- Set the index document name to 'index.html'.
- Set the error document name to '404.html'.
- Click 'Save'.

**Step 6: Upload Website Files** [4:40](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=280)
![Storage account Overview page, with the Blob service section and the Upload button](artifacts/6.jpg)

- Go to 'Blob service' in your storage account.
- Open the container named **$web**. Azure made it when you turned on static website hosting.
- Click 'Upload' and choose both sample pages, `index.html` and `404.html`, or two pages of your own.

**Step 7: Access Your Website** [7:04](https://loom.com/share/95c44fe345c64003a5e720a0336ec0ba?t=424)
![Static website page showing the primary endpoint address, index.html and 404.html](artifacts/7.jpg)

- Copy the primary endpoint URL from the 'Static Website' section.
- Paste the URL into your web browser to access your static website.
- Add a word that doesn't exist to the end of the address. You should see your own `404.html` page.

### Cautionary Notes

- Ensure that your storage account name is unique across Azure.
- Make sure to upload the correct HTML files to the web container to avoid 'web content not found' errors.
- Everything in the **$web** container is public. Don't put private files in it.

### Tips for Efficiency

- Use a text editor like VSCode to create and edit your HTML files before uploading.
- Keep your files organized in a local directory to streamline the upload process.

---

## Clean up

Delete the storage account, or its whole resource group if you made one only for this lab. The site goes offline at once. Keep your own copy of the files, and don't count on getting them back.

---

## Outcome
Successfully hosted and accessed a static HTML website using Azure Blob Storage without deploying a dedicated web server.

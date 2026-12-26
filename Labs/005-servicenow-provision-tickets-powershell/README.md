# Create ServiceNow Tickets with PowerShell

A hands-on lab demonstrating how to provision (create) ServiceNow incident tickets by sending a REST API payload from a PowerShell script.

## Objective
Automate the creation of ServiceNow incident tickets by pushing data to a ServiceNow instance using a PowerShell script.

---

## Skills Practiced
- PowerShell scripting for automation
- Working with a ServiceNow Developer Instance
- Calling REST APIs from PowerShell (Invoke-RestMethod)
- Handling sign-in details for a script (the version here asks for them when it runs)
- Building and sending a request payload (example: JSON body)
- Interpreting API responses (success flags + returned identifiers)
- Verifying records in ServiceNow (Incident table search)
- Basic troubleshooting when records don’t immediately appear

---

## Tools Used
- ServiceNow Developer Instance
- ServiceNow Incident table/module
- Windows PowerShell (PowerShell terminal)
- ServiceNow REST/Table API (example: Incident endpoint)
- (Optional) Text editor or IDE for script review (example: VS Code)

---

## Steps Performed
## Provisioning Tickets in ServiceNow Using PowerShell

### Objective

This SOP outlines the steps to provision tickets into ServiceNow using a PowerShell script for automation, particularly for bulk updates.

### Key Steps

> The pictures show an earlier version of the script, which kept the sign-in details in the file and printed every field. The script here was written later, in December 2026. It asks for the password instead and prints three fields. It hasn't been run on a live instance yet.

**1. Prepare Your Environment**

![Empty PowerShell window open in front of the script in Notepad](artifacts/4.jpg)

- Open your PowerShell terminal.
- Ensure you have access to your own ServiceNow developer instance. Don't try this on your employer's system.

**2. Get the PowerShell Script**

- Open [New-ServiceNowIncident.ps1](resources/New-ServiceNowIncident.ps1), click **Download raw file**, and read it before you run it.
- You don't need to edit it. It takes your instance name as a setting, and asks for your username and password when it runs.

**3. Go to the Script's Folder**

- In PowerShell, use `cd` to go to the folder that holds the script.

**4. Execute the Script**

- Run it with the name of your own instance, the part of the address before `.service-now.com`:

  ```powershell
  .\New-ServiceNowIncident.ps1 -Instance "your-instance"
  ```

- Type your username and password in the window that opens.
- If Windows says that running scripts is disabled or that the script isn't digitally signed, run these two lines, then try again. The first allows scripts in this window only. The second tells Windows that you trust this one file.

  ```powershell
  Set-ExecutionPolicy -Scope Process RemoteSigned
  Unblock-File .\New-ServiceNowIncident.ps1
  ```

**5. Note the Ticket Number**

![PowerShell output after the script ran, listing the new ticket's fields and its short description](artifacts/5.jpg)

- Note the ticket number in the output. It starts with INC.

**6. Search for the Incident in ServiceNow**

![ServiceNow incident list filtered by ticket number, showing no records](artifacts/6.jpg)

- Log into your ServiceNow instance.
- Navigate to the incidents section.
- Search for the ticket number.
- The list may say "No records to display", as in this picture. That is the list's filter, not a failed ticket.

**7. Verify the Incident**

![ServiceNow incident list with filters cleared, showing the new ticket in the last row](artifacts/8.jpg)

- Clear the filter: click **All** at the start of the filter line above the list, then search again.
- Open the ticket and check its short description.

### Cautionary Notes

- Ensure that you have the necessary permissions to access and modify ServiceNow data.
- Never write a password in a script, a screenshot or a recording. A file or picture is easily shared, and an old copy stays readable.
- A 401 error means that the username or password is wrong. A 403 error means that the account may not create incidents.

### Tips for Efficiency

- Change the ticket's text with settings, for example `-ShortDescription "Printer offline"`.
- Keep a record of the ticket numbers, so you can delete the test tickets afterwards.

---

## Clean up

Open each test ticket in ServiceNow and click **Delete**. Close the PowerShell window.

---

## Outcome
Successfully created a ServiceNow incident via a PowerShell REST call and confirmed the new ticket appeared in the ServiceNow Incident list.

<#
.SYNOPSIS
  Creates one incident in your own ServiceNow developer instance.
.EXAMPLE
  .\New-ServiceNowIncident.ps1 -Instance "your-instance"
.NOTES
  The script asks for your username and password when it runs. It never saves them.
  Use it only on an instance that is yours.
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[A-Za-z0-9-]+$')]
    [string]$Instance,

    [string]$ShortDescription = "User locked out of their account",
    [string]$Description = "User put in wrong password too many times and is unable to reset their own password",
    [string]$Category = "software",
    [string]$Subcategory = "os",

    # 1 is high, 2 is medium, 3 is low
    [ValidateSet("1", "2", "3")][string]$Impact = "3",
    [ValidateSet("1", "2", "3")][string]$Urgency = "3"
)

$ErrorActionPreference = "Stop"

$credential = Get-Credential -Message "Sign in to $Instance.service-now.com"
$uri = "https://$Instance.service-now.com/api/now/table/incident"

$body = @{
    short_description = $ShortDescription
    description       = $Description
    category          = $Category
    subcategory       = $Subcategory
    impact            = $Impact
    urgency           = $Urgency
} | ConvertTo-Json

$request = @{
    Uri         = $uri
    Method      = "Post"
    Headers     = @{ Accept = "application/json" }
    ContentType = "application/json; charset=utf-8"
    Credential  = $credential
    Body        = $body
}
$response = Invoke-RestMethod @request

if (-not $response.result.number) {
    throw "No ticket came back. Open your instance in a browser to wake it, then try again."
}

$response.result | Select-Object number, short_description, sys_created_on | Format-List

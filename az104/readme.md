# Az 104 prep

https://github.com/kodekloudhub/AZ-104

https://notes.kodekloud.com/docs/Updated-AZ-104-Microsoft-Azure-Administrator/Introduction/Course-Introduction

## Entra ID Editions

1. p1
2. p2
3. governance
4. free

## User Accounts

* User: Represents an individual with access to services.
* Group: A collection of users often managed together.
* Managed Identity: The identity associated with a service in Azure (such as a virtual machine or app service) that enables secure access to other services.
* Service Principal: Similar to on-premises service accounts, these are used for automated tasks or to execute processes on behalf of a user.

### Types of accounts

1. Cloud Identities
2. Guest Accounts Created for external users (Such as contracts or partners)
3. Directory Synced Users (On-Premises AD)

## Group Accounts

Security Groups

Example: Hiring Managers, Membership type Assigned

Microsoft 365 Groups

Assignment Types

1. Assigned - If you want to assign a member to a group manually.
2. Dynamic User - If you want to assign a group of users based on attributes, such as department or location.
3. Dynamic Device - If you want to assign a group of devices based on attributes, such as operating system or device type.

## Self-Service Password Reset

Enable SSPR and set up authenticator app as one of the authentication methods.

## Multi Tenant Environments

* Each tenant is a completely isolated instance of Azure Entra ID
* Relationship between tenants
* Resource and Administration independence
* Sync independence

Make it easier on yourself with multi tenants by changing the theme

# 2. Governance

policy examples:
* require tags
* require  tags
* allow locations

initiatives:
* a collection of policies that can be assigned to a scope
* such as fedramp compliant



# 3. Administer Azure Resources



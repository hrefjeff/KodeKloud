# App Service Plan

App Service Plan abstracts much of the infrastructure management for you. The cloud provider manages the underlying resources (such as VMs and the operating system), while you choose the appropriate runtime—like ASP.NET Core or Python—and deploy your application along with its data. Essentially, an App Service Plan defines a collection of compute resources that power your App Service (or application).

| Layer                    | app Service Examples    |
|--------------------------|-------------------------|
| Data and Access          | .Net or Python & Data   |
| Applications             | .Net or Python & Data   | 
| Runtime                  | ASP.NET core or Python  |
| Operating System         | Linux App Service Plan  |
| Virual Machines          | Linux App Service Plan  |
| Storage/Network/Compute  | Linux App Service Plan  |

App service is the application. App service plan is the infrastructure. 

Max backup for app service is 4GB. Azure Backup is going to need to be used after that limit is exceeded.

Basic doesn't provide autoscaling. Standard (up to 5) and above are supported.

# Container apps

Container instances - single container.

Container groups - a grouping of containers (like docker compose) Best used for containers that need stuff like side cars

Container apps - simplified alternative to AKS. 

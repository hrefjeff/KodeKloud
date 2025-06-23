# Azure Storage

Ways to access Azure Storage:

- Access keys
  * Like the root password of a storage account.
- SAS
  * Provides secure delegated access to resources.
  * Append the SAS token to the URL of the resource.
  * `blahblah.blob.core.windows.net/container/blob?sv=2020-08-04&ss=b&srt=sco&sp=rwdlacup&se=2023-10-31T21:00:00Z&st=2023-10-31T13:00:00Z&spr=https,http&sig=signature`
  * `sv` - Service version.
  * `ss` - Services (blob, file, queue, table).
  * `srt` - Resource types (service, container, object).
  * `sp` - Permissions (read, write, delete, list, add, create, update, process).
  * `se` - Expiry time of the SAS token.
  * `st` - Start time of the SAS token.
  * `spr` - Protocols allowed (https, http).
  * `sig` - Signature for authentication.
- **Entra ID (most recommended way of authenticating)**
  * Azure Active Directory (AAD) for identity management.
  * [setting-up-a-service-principal-for-storage-access-in-azure-portal](https://notes.kodekloud.com/docs/Updated-AZ-104-Microsoft-Azure-Administrator/Administer-Azure-Storage/Microsoft-Entra-ID-Authentication#setting-up-a-service-principal-for-storage-access-in-azure-portal)
  *
- Anonymous access
  * Public access without authentication.

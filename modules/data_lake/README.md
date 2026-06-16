# Data Lake Module

Azure Data Lake Storage Gen2 module for the data platform.

## Features

- Hierarchical namespace enabled for ADLS Gen2
- Default file systems: raw, processed, curated, archive
- Automatic diagnostic logging to Log Analytics
- HTTPS-only access enforcement
- System-assigned managed identity support

## Usage

```hcl
module "data_lake" {
  source = "./modules/data_lake"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  project_name        = "mycompany"
  environment         = "dev"
  storage_account_sku = "Standard_LRS"
  tags                = local.common_tags
}
```

## Inputs

- `resource_group_name` - Resource group name
- `location` - Azure region
- `project_name` - Project name prefix
- `environment` - Environment name
- `storage_account_sku` - Storage SKU (default: Standard_LRS)
- `log_analytics_workspace_id` - Log Analytics workspace ID for diagnostics
- `tags` - Resource tags

## Outputs

- `storage_account_id` - Storage account ID
- `storage_account_name` - Storage account name
- `storage_account_primary_blob_endpoint` - Primary blob endpoint
- `file_system_ids` - Map of file system IDs

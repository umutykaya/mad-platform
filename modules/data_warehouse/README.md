# Data Warehouse Module

Azure Synapse Analytics module for the data platform.

## Features

- Synapse workspace with dedicated SQL pool ready
- Managed virtual networking
- Azure AD integration
- Automatic diagnostic logging
- Firewall rules for Azure services

## Usage

```hcl
module "data_warehouse" {
  source = "./modules/data_warehouse"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  project_name        = "mycompany"
  environment         = "dev"
  sql_admin_login     = var.sql_admin_login
  sql_admin_password  = var.sql_admin_password
  tags                = local.common_tags
}
```

## Inputs

- `resource_group_name` - Resource group name
- `location` - Azure region
- `project_name` - Project name prefix
- `environment` - Environment name
- `sql_admin_login` - SQL administrator login (sensitive)
- `sql_admin_password` - SQL administrator password (sensitive)
- `log_analytics_workspace_id` - Log Analytics workspace ID
- `tags` - Resource tags

## Outputs

- `workspace_id` - Synapse workspace ID
- `workspace_name` - Synapse workspace name
- `connectivity_endpoints` - Workspace connectivity endpoints

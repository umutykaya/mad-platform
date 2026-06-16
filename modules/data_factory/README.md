# Data Factory Module

Azure Data Factory module for the data platform.

## Features

- Data Factory with system-assigned managed identity
- Automatic diagnostic logging
- Monitor action group integration
- Activity and pipeline run tracking

## Usage

```hcl
module "data_factory" {
  source = "./modules/data_factory"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  project_name        = "mycompany"
  environment         = "dev"
  tags                = local.common_tags
}
```

## Inputs

- `resource_group_name` - Resource group name
- `location` - Azure region
- `project_name` - Project name prefix
- `environment` - Environment name
- `log_analytics_workspace_id` - Log Analytics workspace ID
- `tags` - Resource tags

## Outputs

- `data_factory_id` - Data Factory ID
- `data_factory_name` - Data Factory name

# Monitoring Module

Log Analytics and Application Insights module for the data platform.

## Features

- Log Analytics workspace with configurable retention
- Application Insights instance
- Monitor action group for alert routing
- Environment-aware retention policies

## Usage

```hcl
module "monitoring" {
  source = "./modules/monitoring"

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
- `tags` - Resource tags

## Outputs

- `log_analytics_workspace_id` - Log Analytics workspace ID
- `log_analytics_workspace_name` - Log Analytics workspace name
- `application_insights_id` - Application Insights ID
- `application_insights_instrumentation_key` - App Insights instrumentation key

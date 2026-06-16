resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

  tags = merge(
    var.tags,
    {
      Environment = var.environment
      CreatedAt   = timestamp()
    }
  )
}

module "monitoring" {
  count = var.enable_monitoring ? 1 : 0

  source = "./modules/monitoring"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  project_name        = var.project_name
  environment         = var.environment
  tags                = azurerm_resource_group.rg.tags
}

module "data_lake" {
  count = var.enable_data_lake ? 1 : 0

  source = "./modules/data_lake"

  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  project_name                    = var.project_name
  environment                     = var.environment
  storage_account_sku             = var.data_lake_sku
  log_analytics_workspace_id      = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : null
  tags                            = azurerm_resource_group.rg.tags

  depends_on = [azurerm_resource_group.rg]
}

module "data_warehouse" {
  count = var.enable_data_warehouse ? 1 : 0

  source = "./modules/data_warehouse"

  resource_group_name        = azurerm_resource_group.rg.name
  location                   = azurerm_resource_group.rg.location
  project_name               = var.project_name
  environment                = var.environment
  sql_admin_login            = var.synapse_sql_admin_login
  sql_admin_password         = var.synapse_sql_admin_password
  log_analytics_workspace_id = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : null
  tags                       = azurerm_resource_group.rg.tags

  depends_on = [azurerm_resource_group.rg]
}

module "data_factory" {
  count = var.enable_data_factory ? 1 : 0

  source = "./modules/data_factory"

  resource_group_name        = azurerm_resource_group.rg.name
  location                   = azurerm_resource_group.rg.location
  project_name               = var.project_name
  environment                = var.environment
  log_analytics_workspace_id = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : null
  tags                       = azurerm_resource_group.rg.tags

  depends_on = [azurerm_resource_group.rg]
}

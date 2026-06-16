resource "azurerm_storage_account" "synapse" {
  name                      = substr(lower(replace("${var.project_name}${var.environment}synapse", "-", "")), 0, 24)
  resource_group_name       = var.resource_group_name
  location                  = var.location
  account_tier              = "Standard"
  account_replication_type  = "LRS"
  is_hns_enabled            = true
  https_traffic_only_enabled = true

  tags = var.tags
}

resource "azurerm_storage_data_lake_gen2_filesystem" "synapse" {
  name               = "synapse"
  storage_account_id = azurerm_storage_account.synapse.id
}

resource "azurerm_synapse_workspace" "workspace" {
  name                                 = "${var.project_name}-${var.environment}-synapse"
  resource_group_name                  = var.resource_group_name
  location                             = var.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_data_lake_gen2_filesystem.synapse.id
  sql_administrator_login              = var.sql_admin_login
  sql_administrator_login_password     = var.sql_admin_password
  managed_virtual_network_enabled      = true

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

resource "azurerm_synapse_firewall_rule" "allow_azure_services" {
  name                 = "AllowAzureServices"
  synapse_workspace_id = azurerm_synapse_workspace.workspace.id
  start_ip_address     = "0.0.0.0"
  end_ip_address       = "0.0.0.0"
}

resource "azurerm_monitor_diagnostic_setting" "synapse" {
  count = var.log_analytics_workspace_id != null ? 1 : 0

  name                       = "${azurerm_synapse_workspace.workspace.name}-diag"
  target_resource_id         = azurerm_synapse_workspace.workspace.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "BuiltinSqlReqsEnded"
  }

  enabled_log {
    category = "IntegrationActivityRuns"
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

resource "azurerm_data_factory" "adf" {
  name                = "${var.project_name}-${var.environment}-adf"
  resource_group_name = var.resource_group_name
  location            = var.location

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags
}

resource "azurerm_monitor_diagnostic_setting" "adf" {
  count = var.log_analytics_workspace_id != null ? 1 : 0

  name                       = "${azurerm_data_factory.adf.name}-diag"
  target_resource_id         = azurerm_data_factory.adf.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "ActivityRuns"
  }

  enabled_log {
    category = "PipelineRuns"
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

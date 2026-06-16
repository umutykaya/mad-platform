locals {
  storage_account_name = replace("${var.project_name}${var.environment}datalake", "-", "")
  
  # Default file systems for data lake
  file_systems = [
    "raw",
    "processed",
    "curated",
    "archive"
  ]
}

resource "azurerm_storage_account" "data_lake" {
  name                             = substr(lower(replace("${var.project_name}${var.environment}datalake", "-", "")), 0, 24)
  resource_group_name              = var.resource_group_name
  location                         = var.location
  account_tier                     = "Standard"
  account_replication_type         = var.storage_account_sku == "Standard_LRS" ? "LRS" : "GRS"
  access_tier                      = "Hot"
  is_hns_enabled                   = true
  https_traffic_only_enabled       = true
  shared_access_key_enabled        = true
  cross_tenant_replication_enabled = false

  tags = var.tags
}

# Create default file systems
resource "azurerm_storage_data_lake_gen2_filesystem" "containers" {
  for_each = toset(local.file_systems)

  name               = each.value
  storage_account_id = azurerm_storage_account.data_lake.id
}

# Diagnostic settings
resource "azurerm_monitor_diagnostic_setting" "data_lake" {
  count = var.log_analytics_workspace_id != null ? 1 : 0

  name                       = "${azurerm_storage_account.data_lake.name}-diag"
  target_resource_id         = azurerm_storage_account.data_lake.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  enabled_log {
    category = "StorageRead"
  }

  enabled_log {
    category = "StorageWrite"
  }

  enabled_log {
    category = "StorageDelete"
  }

  metric {
    category = "Transaction"
    enabled  = true
  }
}

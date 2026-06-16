output "resource_group_id" {
  value       = azurerm_resource_group.rg.id
  description = "The ID of the resource group."
}

output "resource_group_name" {
  value       = azurerm_resource_group.rg.name
  description = "The name of the resource group."
}

output "data_lake_storage_id" {
  value       = var.enable_data_lake ? module.data_lake[0].storage_account_id : null
  description = "The ID of the Data Lake storage account."
}

output "data_lake_storage_endpoint" {
  value       = var.enable_data_lake ? module.data_lake[0].storage_account_primary_blob_endpoint : null
  description = "The primary blob endpoint of the Data Lake storage account."
}

output "data_warehouse_workspace_id" {
  value       = var.enable_data_warehouse ? module.data_warehouse[0].workspace_id : null
  description = "The ID of the Synapse workspace."
}

output "data_factory_id" {
  value       = var.enable_data_factory ? module.data_factory[0].data_factory_id : null
  description = "The ID of the Azure Data Factory."
}

output "log_analytics_workspace_id" {
  value       = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_id : null
  description = "The ID of the Log Analytics workspace."
}

output "log_analytics_workspace_name" {
  value       = var.enable_monitoring ? module.monitoring[0].log_analytics_workspace_name : null
  description = "The name of the Log Analytics workspace."
}

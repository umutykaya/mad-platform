output "storage_account_id" {
  value       = azurerm_storage_account.data_lake.id
  description = "The ID of the Data Lake storage account."
}

output "storage_account_name" {
  value       = azurerm_storage_account.data_lake.name
  description = "The name of the Data Lake storage account."
}

output "storage_account_primary_blob_endpoint" {
  value       = azurerm_storage_account.data_lake.primary_blob_endpoint
  description = "The primary blob endpoint of the storage account."
}

output "file_system_ids" {
  value       = { for fs in azurerm_storage_data_lake_gen2_filesystem.containers : fs.name => fs.id }
  description = "The IDs of the created file systems (containers)."
}

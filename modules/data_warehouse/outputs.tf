output "workspace_id" {
  value       = azurerm_synapse_workspace.workspace.id
  description = "The ID of the Synapse workspace."
}

output "workspace_name" {
  value       = azurerm_synapse_workspace.workspace.name
  description = "The name of the Synapse workspace."
}

output "connectivity_endpoints" {
  value       = azurerm_synapse_workspace.workspace.connectivity_endpoints
  description = "Connectivity endpoints for the Synapse workspace."
}

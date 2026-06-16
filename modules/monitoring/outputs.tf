output "log_analytics_workspace_id" {
  value       = azurerm_log_analytics_workspace.law.id
  description = "The ID of the Log Analytics workspace."
}

output "log_analytics_workspace_name" {
  value       = azurerm_log_analytics_workspace.law.name
  description = "The name of the Log Analytics workspace."
}

output "application_insights_id" {
  value       = azurerm_application_insights.appinsights.id
  description = "The ID of the Application Insights instance."
}

output "application_insights_instrumentation_key" {
  value       = azurerm_application_insights.appinsights.instrumentation_key
  sensitive   = true
  description = "The instrumentation key for Application Insights."
}

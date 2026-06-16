variable "resource_group_name" {
  type        = string
  description = "The name of the resource group."
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created."
}

variable "project_name" {
  type        = string
  description = "Project name to be used as a prefix for resource names."
}

variable "environment" {
  type        = string
  description = "Environment name (dev, staging, prod)."
}

variable "storage_account_sku" {
  type        = string
  description = "SKU for the storage account."
  default     = "Standard_LRS"
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "The ID of the Log Analytics workspace for diagnostics."
  default     = null
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources."
  default     = {}
}

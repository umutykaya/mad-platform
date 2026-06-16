variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where the data platform resources will be created."
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be deployed (e.g., East US, West Europe)."
}

variable "environment" {
  type        = string
  description = "Environment name (dev, staging, prod)."
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "project_name" {
  type        = string
  description = "Project name to be used as a prefix for resource names."
  validation {
    condition     = can(regex("^[a-z0-9]{3,10}$", var.project_name))
    error_message = "Project name must be 3-10 lowercase alphanumeric characters."
  }
}

variable "enable_data_lake" {
  type        = bool
  description = "Enable Data Lake storage deployment."
  default     = true
}

variable "enable_data_warehouse" {
  type        = bool
  description = "Enable Data Warehouse (Azure Synapse) deployment."
  default     = true
}

variable "enable_data_factory" {
  type        = bool
  description = "Enable Azure Data Factory deployment."
  default     = true
}

variable "enable_monitoring" {
  type        = bool
  description = "Enable monitoring and diagnostics."
  default     = true
}

variable "data_lake_sku" {
  type        = string
  description = "SKU for Data Lake storage account (Standard_LRS, Standard_GRS, etc.)."
  default     = "Standard_LRS"
}

variable "synapse_sql_admin_login" {
  type        = string
  description = "SQL Administrator login for Synapse."
  sensitive   = true
  default     = ""
}

variable "synapse_sql_admin_password" {
  type        = string
  description = "SQL Administrator password for Synapse."
  sensitive   = true
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to all resources."
  default = {
    Managed_By = "Terraform"
    Project    = "DataPlatform"
  }
}

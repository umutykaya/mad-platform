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

variable "tags" {
  type        = map(string)
  description = "Tags to apply to resources."
  default     = {}
}

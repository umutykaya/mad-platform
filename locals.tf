locals {
  resource_prefix = "${var.project_name}-${var.environment}"

  common_tags = merge(
    var.tags,
    {
      Environment = var.environment
      Project     = var.project_name
      ManagedBy   = "Terraform"
      CreatedDate = timestamp()
    }
  )

  # Naming conventions
  storage_account_name = replace("${local.resource_prefix}sa", "-", "")
  synapse_workspace    = "${local.resource_prefix}-synapse"
  data_factory_name    = "${local.resource_prefix}-adf"
  log_analytics_name   = "${local.resource_prefix}-law"
}

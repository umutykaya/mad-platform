terraform {
  required_version = ">= 1.3"
}

module "data_platform" {
  source = "../../"

  resource_group_name = "rg-data-platform-prod"
  location            = "eastus"
  environment         = "prod"
  project_name        = "datalake"
  
  enable_data_lake      = true
  enable_data_warehouse = true
  enable_data_factory   = true
  enable_monitoring     = true

  data_lake_sku = "Standard_GRS"

  synapse_sql_admin_login    = "sqladmin"
  synapse_sql_admin_password = "P@ssw0rd1234!"

  tags = {
    Environment = "prod"
    Example     = "complete"
    CostCenter  = "analytics"
  }
}

output "data_platform" {
  value = module.data_platform
}

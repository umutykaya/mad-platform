terraform {
  required_version = ">= 1.3"
}

module "data_platform" {
  source = "../../"

  resource_group_name = "rg-data-platform-dev"
  location            = "eastus"
  environment         = "dev"
  project_name        = "datalake"
  
  enable_data_lake      = true
  enable_data_warehouse = false
  enable_data_factory   = false
  enable_monitoring     = true

  tags = {
    Environment = "dev"
    Example     = "default"
  }
}

output "data_platform" {
  value = module.data_platform
}

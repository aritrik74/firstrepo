terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.62.0"
    }
  }
  # backend "azurerm" {
  #     resource_group_name  = "example"
  #     storage_account_name = "projecttest1"
  #     container_name       = "terraform-state"
  #     key                  = "terraform-statefile.tfstate" 
  # }
}

provider "azurerm" {
  features {

  }
}
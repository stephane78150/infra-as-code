terraform {
  required_version = ">= 1.17"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.39"
    }
  }

   backend "azurerm" {
      resource_group_name  = "tfstate"
      storage_account_name = "tfstatesjutin1977"
      container_name       = "tfstate"
      key                  = "calories.tfstate"
      use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {
     virtual_machine {
      delete_os_disk_on_deletion = true
    }
  }
}

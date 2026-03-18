terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state-lab3"
    storage_account_name = "tfstatekadyliak09"
    container_name       = "tf-state-lab3-kadyliak-sofiia-09"
    key                  = "env/dev/var-09.tfstate"
  }
}

provider "azurerm" {
  features {}
}
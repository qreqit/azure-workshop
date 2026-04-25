terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.61"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.8"
    }
  }

  required_version = ">= 1.13"
}

provider "azurerm" {
  features {}
}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.61"
    }

    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.8"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.8"
    }
  }

  required_version = ">= 1.13"
}

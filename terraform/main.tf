terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  # Auth comes from your Azure CLI login. azurerm 4.x requires a subscription id;
  # supply it via the environment (keeps it out of the repo):
  #   export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
}

# Reference the EXISTING resource group (we don't manage its lifecycle here).
data "azurerm_resource_group" "rg" {
  name = "ohadca-test-group"
}

# Storage account names are globally unique; a random suffix avoids collisions.
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

resource "azurerm_storage_account" "tf" {
  name                            = "ohadcatf${random_string.suffix.result}"
  resource_group_name             = data.azurerm_resource_group.rg.name
  location                        = data.azurerm_resource_group.rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false

  tags = {
    environment = "dev"
  }
}

output "storage_account_name" {
  value = azurerm_storage_account.tf.name
}

output "storage_account_id" {
  value = azurerm_storage_account.tf.id
}

output "primary_blob_endpoint" {
  value = azurerm_storage_account.tf.primary_blob_endpoint
}

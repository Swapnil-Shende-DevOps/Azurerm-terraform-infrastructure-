terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "5.16.0"
        }
    }
    # backend "azurerm" {
    #     resource_group_name = "backend_rg"
    #     storage_account_name = "backend_storage"
    #     container_name = "backend_container"
    #     key = "dev_statefile" 
    # }
}

provider "azurerm" {
    features {}
}
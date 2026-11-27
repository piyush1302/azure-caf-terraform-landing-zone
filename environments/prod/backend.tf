terraform {
  backend "azurerm" {
    resource_group_name  = "ent-tfstate-rg"
    storage_account_name = "enttfstateprod01"
    container_name       = "tfstate"
    key                  = "caf-landing-zone-prod.tfstate"
    use_azuread_auth     = true
  }
}

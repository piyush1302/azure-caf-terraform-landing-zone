terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

module "caf_hierarchy" {
  source               = "../../modules/management-groups"
  org_name             = var.org_name
  tenant_root_group_id = var.tenant_root_group_id
}

module "hub_spoke" {
  source               = "../../modules/hub-spoke-network"
  prefix               = var.prefix
  location             = var.location
  hub_cidr             = "10.100.0.0/16"
  gateway_subnet_cidr  = "10.100.0.0/26"
  firewall_subnet_cidr = "10.100.1.0/26"
  spokes = {
    app-aks = { cidr = "10.101.0.0/16" }
    shared  = { cidr = "10.102.0.0/16" }
  }
  tags = var.tags
}

module "governance" {
  source                     = "../../modules/governance-security"
  prefix                     = var.prefix
  location                   = var.location
  target_management_group_id = module.caf_hierarchy.landing_zones_management_group_id
  tags                       = var.tags
}

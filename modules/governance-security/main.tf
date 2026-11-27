terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

resource "azurerm_resource_group" "management" {
  name     = "${var.prefix}-mgmt-rg"
  location = var.location
  tags     = var.tags
}

resource "azurerm_log_analytics_workspace" "central" {
  name                = "${var.prefix}-central-law"
  location            = azurerm_resource_group.management.location
  resource_group_name = azurerm_resource_group.management.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  daily_quota_gb      = var.daily_log_quota_gb
  tags                = var.tags
}

resource "azurerm_monitor_data_collection_rule" "ama_filtered" {
  name                = "${var.prefix}-ama-dcr"
  resource_group_name = azurerm_resource_group.management.name
  location            = azurerm_resource_group.management.location
  description         = "FinOps-tuned AMA DCR filtering noisy events prior to Log Analytics ingestion."

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.central.id
      name                  = "central-law"
    }
  }

  data_flow {
    streams      = ["Microsoft-Syslog"]
    destinations = ["central-law"]
  }

  data_sources {
    syslog {
      facility_names = ["auth", "authpriv", "kern", "daemon"]
      log_levels     = ["Warning", "Error", "Critical", "Alert", "Emergency"]
      name           = "linux-syslog-critical"
    }
  }

  tags = var.tags
}

data "azurerm_policy_set_definition" "mcsb" {
  display_name = "Microsoft cloud security benchmark"
}

resource "azurerm_management_group_policy_assignment" "mcsb" {
  name                 = "${var.prefix}-mcsb-guardrail"
  management_group_id  = var.target_management_group_id
  policy_definition_id = data.azurerm_policy_set_definition.mcsb.id
  display_name         = "Enterprise MCSB Compliance Baseline"
  enforce              = true
}

variable "prefix" {
  type        = string
  description = "Naming prefix for Azure CAF networking resources."
}

variable "location" {
  type        = string
  description = "Primary Azure region."
}

variable "hub_cidr" {
  type        = string
  description = "IPAM-validated CIDR block for Hub VNet."
}

variable "gateway_subnet_cidr" {
  type        = string
  description = "CIDR block for GatewaySubnet."
}

variable "firewall_subnet_cidr" {
  type        = string
  description = "CIDR block for AzureFirewallSubnet (/26 minimum)."
}

variable "private_dns_zones" {
  type        = list(string)
  description = "Central Private DNS zones for PaaS Private Endpoints."
  default = [
    "privatelink.vaultcore.azure.net",
    "privatelink.blob.core.windows.net",
    "privatelink.database.windows.net",
    "privatelink.azurecr.io"
  ]
}

variable "spokes" {
  description = "Map of Spoke VNets and CIDR allocations."
  type = map(object({
    cidr = string
  }))
}

variable "tags" {
  type    = map(string)
  default = {}
}

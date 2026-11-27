output "platform_management_group_id" {
  value = azurerm_management_group.platform.id
}

output "landing_zones_management_group_id" {
  value = azurerm_management_group.landing_zones.id
}

output "corp_management_group_id" {
  value = azurerm_management_group.lz_corp.id
}

output "online_management_group_id" {
  value = azurerm_management_group.lz_online.id
}

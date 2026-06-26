output "resource_group_name" {
  value = azurerm_resource_group.ranjeet-rg.name
}

output "workspace_name" {
  value = azurerm_log_analytics_workspace.law.name
}

output "action_group_name" {
  value = azurerm_monitor_action_group.ag.name
}
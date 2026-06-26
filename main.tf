

resource "azurerm_resource_group" "ranjeet-rg" {
  name     = "ranjeet-monitor-rg"
  location = "Central India"
}

resource "azurerm_log_analytics_workspace" "law" {
  name                = "ranjeetmonitorworkspace123"
  location            = azurerm_resource_group.ranjeet-rg.location
  resource_group_name = azurerm_resource_group.ranjeet-rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_action_group" "ag" {
  name                = "ranjeetmonitor-actiongroup"
  resource_group_name = azurerm_resource_group.ranjeet-rg.name
  short_name          = "monag"

  email_receiver {
    name          = "ranjeetadmin"
    email_address = "ranjeetkumar076@gmail.com"
  }
}

resource "azurerm_monitor_metric_alert" "cpu_alert" {
  name                = "high-cpu-alert"
  resource_group_name = azurerm_resource_group.ranjeet-rg.name
  scopes              = [azurerm_resource_group.ranjeet-rg.id]
  description         = "Alert if CPU usage is high"
  severity            = 2

  criteria {
    metric_namespace = "Microsoft.Resources/subscriptions"
    metric_name      = "CpuPercentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.ag.id
  }
}

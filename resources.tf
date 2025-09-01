resource "azurerm_subnet" "example" {
  name                 = var.firewall_snet_name
  resource_group_name  = var.rg_name
  virtual_network_name = var.vnet_name
  address_prefixes     = var.fw_snet_address_space
}

resource "azurerm_public_ip" "example"{
    name = var.public_ip_name
    location = var.location
    resource_group_name = var.rg_name
    allocation_method = "Static"
    sku = "Standard"
}

resource "azurerm_firewall" "example"{
    name = var.firewall_name
    location = var.location
    resource_group_name = var.rg_name
    sku_name = var.firewall_sku
    sku_tier = var.firewall_sku_tier

    ip_configuration {
      name = var.pip_config_name
      subnet_id = resource.azurerm_subnet.example.id
      public_ip_address_id = resource.azurerm_public_ip.example.id
    }
}

resource "azurerm_log_analytics_workspace" "example"{
  name = var.log_analytics_ws_name
  location = var.location
  resource_group_name = var.rg_name
  sku = "Free"
  retention_in_days = 30

}
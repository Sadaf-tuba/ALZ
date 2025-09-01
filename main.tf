terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.42.0"
    }
  }
}
provider "azurerm"{

    features{}
    subscription_id = ""
}

resource "azurerm_resource_group" "example" {
  name = var.rg_name
  location = var.location
}
resource "azurerm_virtual_network" "example"{
  name = var.vnet_name
  location = var.location
  resource_group_name = var.rg_name
  address_space = var.address_space
}
resource "azurerm_subnet" "example"{
 name = var.subnet_name
 virtual_network_name = var.vnet_name
 resource_group_name = var.rg_name
 address_prefixes = var.subnet_address
}
resource "azurerm_network_security_group" "example"{
 name = var.nsg_name
 location = var.location
 resource_group_name = var.rg_name

 security_rule{

    name = "Deny-All-Inbound"
    priority = 100
    direction = "Inbound"
    access = "Deny"
    protocol = "*"
    source_port_range = "*"
    destination_port_range = "*"
    source_address_prefix = "*"
    destination_address_prefix = "*"

  }
}
resource "azurerm_subnet_network_security_group_association" "example"{
    subnet_id = resource.azurerm_subnet.example.id
    network_security_group_id = resource.azurerm_network_security_group.example.id
}
  
resource "azurerm_route_table" "example" {
 name = var.route_table_name 
 location = var.location
 resource_group_name = var.rg_name

 route{
  name = "route1"
  address_prefix = "*"
  next_hop_type = "VirtualAppliance"
  next_hop_in_ip_address = "*"
 }
 }
resource "azurerm_subnet_route_table_association" "example" {
    subnet_id = resource.azurerm_subnet.example.id
    route_table_id = resource.azurerm_route_table.example.id
}
resource "azurerm_network_watcher" "example" {
 name = var.network_watcher_name
location = var.location
 resource_group_name = var.rg_name

}
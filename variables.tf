variable "location"{
    description = "value of loaction"
    type = string
}

variable "rg_name"{
    description = "the name of the rg"
    type = string
}

variable "vnet_name"{
    description = "value of vnet"
    type = string
}

variable "address_space"{
    description = "value of address space"
    type = list(string)

}

variable "subnet_name"{
    description = "value of vnet"
    type = string
}

variable "subnet_address"{
    description = "value of vnet"
    type = list(string)
}

variable "nsg_name"{
    description = "value of nsg"
    type = string
}

variable "route_table_name"{
    description = "value of route table name"
    type = string
}

variable "network_watcher_name"{
    description = "value of n/w watcher name"
    type = string
}


variable "fw_snet_address_space"{
    description = "value of fw snet name"
    type = list(string)
}


variable "public_ip_name"{
    description = "value of pip name"
    type = string
}

variable "pip_config_name" {
   description = "value of pip config name"
   type = string
   }

variable "firewall_snet_name"{
    description = "value of firewall subnet name"
    type = string
}

variable "firewall_name"{
    description = "value of firewall name"
    type = string
}

variable "firewall_sku"{
    description = "value of fw sku name"
    type = string
    default = "AZFW_VNet"
}

variable "firewall_sku_tier"{
    description = "value of fw sku tier"
    type = string
    default = "Standard"
}

variable "log_analytics_ws_name"{
    description = "value of log analytics workspace name"
    type = string
}
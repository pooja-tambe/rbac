resource "azurerm_virtual_network" "vnet" {
  name = var.vnet_name
  resource_group_name = var.rg_name
  address_space = [ "10.0.0.0/16" ]
  location = var.location
}


#subnet

resource "azurerm_subnet" "subnet" {
  name =var.subnet_name
  resource_group_name = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = [ "10.0.0.0/24" ]
}

#public IP

resource "azurerm_public_ip" "pip" {
  name = "public_IP"
  resource_group_name = var.rg_name
  allocation_method = "Static"
  location = var.location

}

# NIC creation attching subnet & public IP

resource "azurerm_network_interface" "nic" {
  name = var.nic_name
  resource_group_name = var.rg_name
  location = var.location
  

  ip_configuration {
    name = var.nic_attch
    public_ip_address_id = azurerm_public_ip.pip.id
    subnet_id = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"


  }
}

resource "azurerm_network_security_group" "nsg" {
  name = var.nsg_name
  resource_group_name = var.rg_name
  location = var.location

  security_rule {
  name = "SSH_allow"
  priority = "1001"
  direction = "Inbound"
  access = "Allow"
  protocol = "Tcp"
  source_port_range = "*"
  destination_port_range = "22"
  source_address_prefix = "*"
  destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "nsg_attach" {
  network_security_group_id = azurerm_network_security_group.nsg.id
  subnet_id = azurerm_subnet.subnet.id
}
output "vnet" {
  value = azurerm_virtual_network.vnet.name
}
output "subnet" {
  value = azurerm_subnet.subnet.id
}
output "pip" {
  value = azurerm_public_ip.pip.id
}
output "nic" {
  value = azurerm_network_interface.nic.id
}
output "nsg_attach" {
  value = azurerm_subnet_network_security_group_association.nsg_attach.id
}
output "nsg_rule" {
  value = azurerm_network_security_group.nsg.id
}
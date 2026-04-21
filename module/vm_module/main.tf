resource "azurerm_linux_virtual_machine" "vm-rbac" {
  name = var.vm_name
  resource_group_name = var.rg_name
  location = var.location
  size = var.size_vm
  admin_username = "azureuser"
  admin_password = var.admin_password
  network_interface_ids = [ var.nic_id ]
  disable_password_authentication = false


  identity {
    type = "SystemAssigned"
  }



  os_disk {
    caching = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "canonical"
    offer = "001-com-ubuntu-server-jammy"
    version = "latest"
    sku = "22_04-lts"
  }
}
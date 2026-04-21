module "rg" {
  source = "./module/rg_module"
  rg_name = var.rg_name
  location = var.location
}
module "storage" {
  source = "./module/storage_module"
  storage_name = var.storageacc
  rg_name = var.rg_name
  location = var.location
}

module "network" {
  source = "./module/vnet_module"
  nic_name = var.nic_name
  rg_name = var.rg_name
  location = var.location
  subnet_name =var.subnet_name
  vnet_name = var.vnet_name
  nic_attch = var.nic_attch
  nsg_name = var.nsg_name
}
module "key_vault" {
    source = "./module/key_vault"
    key_vault = var.key_vault_name
    rg_name = var.rg_name
    location = var.location
  }
  module "vm" {
    source = "./module/vm_module"
     vm_name = var.vm_name
     rg_name = var.rg_name
     location = var.location
     size_vm = var.size_vm
     admin_password = module.key_vault.key-secrete
     nic_id = module.network.nic
  }
  
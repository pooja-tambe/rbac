data "azurerm_client_config" "current" {
  
}


resource "azurerm_key_vault" "kv" {
  name = var.key_vault
  tenant_id = data.azurerm_client_config.current.tenant_id
  resource_group_name = var.rg_name
  location = var.location
  sku_name = "standard"
rbac_authorization_enabled = false

}
resource "azurerm_key_vault_secret" "kv-secrete" {
  name = "vm-password"
  value = "password@34561"
  key_vault_id = azurerm_key_vault.kv.id

  depends_on = [ azurerm_key_vault_access_policy.access ]

}

## resource "azurerm_key_vault_access_policy" "kv-access" {
 # tenant_id = data.azurerm_client_config.current.tenant_id
  #object_id = data.azurerm_client_config.current.object_id
  #key_vault_id = azurerm_key_vault.kv.id

 #secret_permissions = [ "Set" , "Get" ,"List" ,"Delete" ]
#}


  resource "azurerm_key_vault_access_policy" "access" {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id
    key_vault_id = azurerm_key_vault.kv.id

    secret_permissions = [ "Set" , "Get" , "List" ,"Delete" ]
  }
output "key_vault" {
  value = azurerm_key_vault.kv.id
}
output "key-secrete" {
  value = azurerm_key_vault_secret.kv-secrete.value
}

output "access_policy" {
  value = azurerm_key_vault_access_policy.access.id
}


data "azurerm_subnet" "datasubnet" {

for_each = var.linux_vm
  name                 = each.value.subnetname #take name from already created subnet 
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

#KEY VAULT..................................................................
  


# data "azurerm_key_vault" "keyvault" {   #for entire key vault
#   name                = "testkeyvault1298"
#   resource_group_name = "testrg1"
# }

# resource "azurerm_key_vault_secret" "example" {  # to get to secrets>username
#   name         = "Username"                        #hardcoded
#   key_vault_id = "/subscriptions/d947d9a2-b99f-4bd1-92ca-e5cdd40702e4/resourceGroups/NetworkWatcherRG/providers/Microsoft.KeyVault/vaults/testkeyvault1298"
# }

# resource "azurerm_key_vault_secret" "example" {    # to get to secrets>password
#   name         = "Password"                         #hardcoded
#   key_vault_id = "/subscriptions/d947d9a2-b99f-4bd1-92ca-e5cdd40702e4/resourceGroups/NetworkWatcherRG/providers/Microsoft.KeyVault/vaults/testkeyvault1298"
# }

# data "azurerm_key_vault_secret" "username" {  #fetching it through data block without hardcoding
#   name         = "Username"                        
#   key_vault_id = data.azurerm_key_vault.keyvault.id
# }

# data "azurerm_key_vault_secret" "password" {  #fetching it through data block without hardcoding
#   name         = "Username"                        
#   key_vault_id = data.azurerm_key_vault.keyvault.id
# }
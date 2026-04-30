resource "azurerm_key_vault" "example" {
  name                        = "testkeyvault"
  location                    = "westus"
  resource_group_name         = "rg1"
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
#   soft_delete_retention_days  = 7
  purge_protection_enabled    = false 

  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = "2a177631-f9fa-4426-b009-5c9720bad050"
    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Get",
    ]

    storage_permissions = [
      "Get",
    ]
  }
}
resource "azurerm_storage_account" "example" {
  name                     = var.storagename
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type


  network_rules {
    default_action             = var.nwrules_defaultaction

    var.a == "" ? "default-a" : var.a

  }
  
---------------------------------------------------------------------------------------------------------------
resource "azurerm_storage_account" "example" {
    for_each = var.storage_account_map
  name                     = each.value.storagename
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type


  network_rules {
    default_action             = each.value.network_rules.default
}
  
#OR 

dynamic "network_rules" {      #jab tfvars  m do st declared ho aur dono time network rules k values alag ho to condition k hisab se pick krega 
    for_each = lookup(each.value, "network_rules", {})
    
    content {
        default_action             = lookup(network_rules.value, "default_action", null)
}
}
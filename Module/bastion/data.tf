data "azurerm_subnet" "datasnet" {
    for_each = var.bastion
  name                 = each.value.snetname
  virtual_network_name = each.value.vnet
  resource_group_name  = each.value.resource_group_name
}
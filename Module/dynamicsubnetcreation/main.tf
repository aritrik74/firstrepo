resource "azurerm_resource_group" "rg" {
  name     = "testrg"
  location = "westus"
}
# -----------------------------------------------------------------------------------------------------------

resource "azurerm_virtual_network" "vnet" {
  name                = "example-network"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]
  
dynamic "subnet" {
  for_each = var.subnets
#   iterator = "testsnet"
  content {
    name = subnet.value.name
    address_prefixes = subnet.value.address_prefixes

    # name = testsnet.value.name #when you use iterator
    # address_prefixes = testsnet.value.address_prefixes
  }
}
}

# -------------------------------------------------------------------------------------------
  
  resource "azurerm_virtual_network" "vnet" {
    for_each = var.vnet
  name                = each.value.vname
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address
  
dynamic "subnet" {
  for_each = each.value.subnets

 content {
    name = subnet.value.name
    address_prefixes = subnet.value.address_prefixes 
  }
}
  }
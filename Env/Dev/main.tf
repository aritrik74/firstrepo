#resourcegroup.........................................................

module "resource_group" {
  source = "../../Module/resource group"
  rg_map = var.module_rg

}

#virtualnetwork.........................................................


module "vnet" {
  source     = "../../Module/vnet"
  vnet_map   = var.module_vnet
  depends_on = [module.resource_group]
}

#subnet.....................................................................

module "subnet" {
  source     = "../../Module/subnet"
  subnet     = var.module_subnet
  depends_on = [module.vnet, module.resource_group]
}

#virtualmachine..............................................................

module "virtualmachine" {
  source     = "../../Module/virtualmachine"
  linux_vm   = var.module_vm
  depends_on = [module.subnet]
}
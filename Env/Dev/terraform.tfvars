#resourcegroup

module_rg = {
  rg1 = {
    name     = "rg1"
    location = "westus"
  }
}

#virtualnetwork

module_vnet = {
  vnet1 = {
    name                = "testvnet1"
    location            = "West US"
    resource_group_name = "rg1"
    address_space       = ["10.0.0.0/16"]

  }

  #   vnet2 = {
  #     name                = "testvnet2"
  #     location            = "West US"
  #     resource_group_name = "rg1"
  #     address_space       = ["10.1.0.0/16"]
  #   }
}

#subnet

module_subnet = {

  snet1 = {
    name                 = "testsnet1-frontend"
    resource_group_name  = "rg1"
    virtual_network_name = "testvnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }

  snet2 = {
  name                 = "AzureBastionSubnet"
  resource_group_name  = "rg1"
  virtual_network_name = "testvnet1"
  address_prefix       = ["10.0.2.0/24"]
}

  #   snet2 = {
  #     name                 = "testsnet2-backend"
  #     resource_group_name  = "rg1"
  #     virtual_network_name = "testvnet2"
  #     address_prefixes     = ["10.0.2.0/24"]

  #   }
}

#vm

module_vm = {

  vm1 = {
    pipname              = "testpip1"
    resource_group_name  = "rg1"
    location             = "West US"
    nicname              = "test_nic1"
    vname                = "testvm1"
    vm_size              = "Standard_D2s_v3"
    admin_username       = " adminuser "
    admin_password       = "Z4@pL8!nQ2#vX7"
    subnetname           = "testsnet1-frontend"
    virtual_network_name = "testvnet1"
    osdisk = "myosdisk1"
  }

  vm2 = {
    pipname              = "testpip2"
    resource_group_name  = "rg1"
    location             = "West US"
    nicname              = "test_nic2"
    vname                = "testvm2"
    vm_size              = "Standard_D2s_v3"
    admin_username       = "testadmin"
    admin_password       = "Z4@pL8!nQ2#vX7"
    subnetname           = "testsnet1-frontend"
    virtual_network_name = "testvnet1"
    osdisk = "myosdisk2"
  }
}
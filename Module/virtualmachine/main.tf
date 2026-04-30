resource "azurerm_public_ip" "publicip" {
    for_each = var.linux_vm

  name                = each.value.pipname  
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = "Static"

}


resource "azurerm_network_interface" "nic"{
    for_each = var.linux_vm
  name                = each.value.nicname
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = data.azurerm_subnet.datasubnet[each.key].id #data block created
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.publicip[each.key].id
  }
}

resource "azurerm_virtual_machine" "virtual_machine" {
for_each = var.linux_vm
 name                  = each.value.vname   
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  network_interface_ids = [azurerm_network_interface.nic[each.key].id]
  vm_size               = each.value.vm_size
  
storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = each.value.osdisk
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = "staging"
  }
}






resource "azurerm_public_ip" "publiciplb" {
  # for_each = var.loadbalancer
  name                = "PublicIPForLB"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
}

resource "azurerm_lb" "load_balancer" {
  # for_each = var.loadbalancer
  name                = "TestLoadBalancer"
  location            = var.location
  resource_group_name = var.resource_group_name

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.publiciplb.id
  }

  depends_on = [azurerm_public_ip.publiciplb]
}

resource "azurerm_lb_backend_address_pool" "PoolA" {
  loadbalancer_id = azurerm_lb.load_balancer.id
  name            = "testlb"

#   depends_on = [azurerm_lb_backend_address_pool_address.PoolA]
}

# resource "azurerm_network_interface_backend_address_pool_association" "example" { 

#   for_each = var.linux_vm
#   network_interface_id    = azurerm_network_interface.nic.id 
#   ip_configuration_name   = "internal"
#   backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool.id
# }

resource "azurerm_lb_backend_address_pool_address" "appvm1" {
  name                    = "application_vm1"
  backend_address_pool_id = azurerm_lb_backend_address_pool.PoolA.id
  virtual_network_id      = azurerm_virtual_network.virtual_network.id
  ip_address              = azurerm_network_interface.nic.private_ip_address

  depends_on = [azurerm_lb_backend_address_pool.PoolA]
}

resource "azurerm_lb_backend_address_pool_address" "appvm2" {
  name                    = "application_vm2"
  backend_address_pool_id = azurerm_lb_backend_address_pool.PoolA.id
  virtual_network_id      = azurerm_virtual_network.virtual_network.id
  ip_address              = azurerm_network_interface.nic.private_ip_address

  depends_on = [azurerm_lb_backend_address_pool.PoolA]
}

resource "azurerm_lb_probe" "ProbeA" {
  loadbalancer_id = azurerm_lb_backend_address_pool.PoolA.id
  name            = "probeA"
  port            = 80
}

resource "azurerm_lb_rule" "RuleA" {
  loadbalancer_id                = azurerm_lb_backend_address_pool.PoolA.id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "PublicIPAddress"
} 
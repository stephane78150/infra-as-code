moved {
  from = azurerm_virtual_network.vnet1
  to   = module.network.azurerm_virtual_network.this
}

moved {
  from = azurerm_subnet.subnet1
  to   = module.network.azurerm_subnet.this["subnet1"]
}

moved {
  from = azurerm_network_security_group.nsg
  to   = module.network.azurerm_network_security_group.this
}

moved {
  from = azurerm_subnet_network_security_group_association.subnet1
  to   = module.network.azurerm_subnet_network_security_group_association.this["subnet1"]
}
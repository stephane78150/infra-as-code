module "network" {
  source              = "../modules/network"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  my_ip               = var.my_ip
  subnets             = { subnet1 = 1 }
}
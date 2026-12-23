resource "azurerm_resource_group" "rg" {
  name     = var.rgname
  location = var.region
}

resource "azurerm_public_ip" "public_ip-vm0" {
  name                = "public_ip-vm0"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_interface" "nic" {
  count               = 3
  name                = "nic-vm${count.index}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = module.network.subnet_ids["subnet1"]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = count.index == 0 ? azurerm_public_ip.public_ip-vm0.id : null
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  count                           = 3
  name                            = "vm${count.index}"
  location                        = azurerm_resource_group.rg.location
  resource_group_name             = azurerm_resource_group.rg.name
  size                            = var.vm_size[count.index]
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.nic[count.index].id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.vm_os.publisher
    offer     = var.vm_os.offer
    sku       = var.vm_os.sku
    version   = var.vm_os.version
  }
}


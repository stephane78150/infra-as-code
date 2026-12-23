output "control_plane_public_ip" {
  value = azurerm_public_ip.public_ip-vm0.ip_address
}
variable "rgname" {
  type        = string
  description = "Resource group"
}

variable "region" {
  type        = string
  description = "Region"
  default     = "francecentral"
}

variable "admin_username" {
  type      = string
  sensitive = true
  default   = "azureuser"
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "vm_size" {
  type    = list(string)
  default = ["Standard_D2plds_v7", "Standard_D1plds_v7", "Standard_D1plds_v7"]
}

variable "vm_os" {
  type = map(string)
  default = {
    offer     = "ubuntu-24_04-lts"
    publisher = "Canonical"
    sku       = "server-arm64"
    version   = "latest"
  }
}



variable "my_ip" {
  type        = string
  description = "Mon IPv4 publique"

  validation {
    condition     = can(cidrhost("${var.my_ip}/32", 0))
    error_message = "my_ip doit être une adresse IPv4 valide, sans masque."
  }
}
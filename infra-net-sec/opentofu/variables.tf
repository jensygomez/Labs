variable "ssh_public_key_path" {
  type        = string
  description = "Ruta a la clave publica SSH del proyecto infra-net-sec"
  default     = "~/.ssh/infra_net_sec_ed25519.pub"
}

variable "ssh_private_key_path" {
  type        = string
  description = "Ruta a la clave privada SSH del proyecto infra-net-sec"
  default     = "~/.ssh/infra_net_sec_ed25519"
}

variable "proxmox_password" {
  type        = string
  description = "Password de root@pam en Proxmox"
  sensitive   = true
}

locals {
  ssh_public_key  = trimspace(file(pathexpand(var.ssh_public_key_path)))
  ssh_private_key = trimspace(file(pathexpand(var.ssh_private_key_path)))
}

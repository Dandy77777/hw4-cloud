variable "sa_key_file" {
  description = "путь"
  type        = string
}
variable "cloud_id" { type = string }
variable "folder_id" { type = string }

variable "ssh_pubkey" {
  description = "SSH"
  type        = string
  default     = "~/.ssh/hw4.pub"
}

variable "my_ip_cidr" {
  description = "ingress-правила запрещены"
  type        = string
  default     = ""
}

variable "subnet_cidr" {
  type    = string
  default = "10.10.1.0/24"
}

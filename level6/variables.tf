variable "sa_key_file" {
  description = "Путь к ключу сервисного аккаунта tf-sa (полный путь, без ~)"
  type        = string
}
variable "cloud_id" { type = string }
variable "folder_id" { type = string }

variable "ssh_pubkey" {
  description = "Публичный SSH-ключ, который попадёт на ВМ"
  type        = string
  default     = "~/.ssh/hw4.pub"
}

variable "my_ip_cidr" {
  description = "Мой внешний IP x.x.x.x/32 (пока не используется: ingress-правила запрещены политикой облака)"
  type        = string
  default     = ""
}

variable "subnet_cidr" {
  type    = string
  default = "10.10.1.0/24"
}

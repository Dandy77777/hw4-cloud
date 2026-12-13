variable "sa_key_file" { type = string }
variable "cloud_id"    { type = string }
variable "folder_id"   { type = string }
variable "ssh_pubkey" {
  type    = string
  default = "~/.ssh/hw4.pub"
}

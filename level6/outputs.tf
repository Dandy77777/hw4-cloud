output "subnet_cidr" {
  value = yandex_vpc_subnet.subnet_a.v4_cidr_blocks[0]
}

output "vm_internal_ip" {
  value = yandex_compute_instance.vm.network_interface[0].ip_address
}

output "vm_external_ip" {
  value = yandex_compute_instance.vm.network_interface[0].nat_ip_address
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/hw4 ubuntu@${yandex_compute_instance.vm.network_interface[0].nat_ip_address}"
}

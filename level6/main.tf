# ---------- Сеть ----------
resource "yandex_vpc_network" "net" {
  name = "hw4-net"
}

resource "yandex_vpc_subnet" "subnet_a" {
  name           = "hw4-subnet-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = [var.subnet_cidr]
}

# ---------- Группа безопасности ----------
# Используется группа сети по умолчанию (ingress-правила в облаке запрещены)

# ---------- Образ ----------
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

# ---------- ВМ ----------
resource "yandex_compute_instance" "vm" {
  name        = "hw4-vm-1"
  hostname    = "hw4-vm-1"
  platform_id = "standard-v3"
  zone        = "ru-central1-a"

  resources {
    cores         = 2
    memory        = 1
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.subnet_a.id
    nat                = true
    security_group_ids = [yandex_vpc_network.net.default_security_group_id]
  }

  scheduling_policy {
    preemptible = true
  }

  metadata = {
    ssh-keys = "ubuntu:${trimspace(file(pathexpand(var.ssh_pubkey)))}"
  }
}

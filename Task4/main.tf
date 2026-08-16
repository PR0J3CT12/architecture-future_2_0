terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.100.0"
    }
  }
  required_version = ">= 1.5.0"
}

provider "yandex" {
  service_account_key_file = var.sa_key_file
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.zone
}

resource "yandex_vpc_network" "ai_domain_network" {
  name = var.network_name
}

resource "yandex_vpc_subnet" "ai_domain_subnet" {
  name           = "${var.network_name}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.ai_domain_network.id
  v4_cidr_blocks = [var.subnet_cidr]
}

resource "yandex_vpc_security_group" "ai_domain_sg" {
  name       = "${var.network_name}-sg"
  network_id = yandex_vpc_network.ai_domain_network.id

  ingress {
    protocol       = "TCP"
    description    = "SSH доступ для администрирования пилотного окружения"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTPS для доступа к API ИИ-сервисов"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol       = "ANY"
    description    = "Исходящий трафик без ограничений"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }
}

data "yandex_compute_image" "boot_image" {
  family = var.image_family
}

resource "yandex_compute_disk" "ai_domain_boot_disk" {
  name     = "${var.vm_name}-boot-disk"
  zone     = var.zone
  image_id = data.yandex_compute_image.boot_image.id
  type     = var.boot_disk_type
  size     = var.boot_disk_size
}

resource "yandex_compute_instance" "ai_domain_vm" {
  name        = var.vm_name
  zone        = var.zone
  platform_id = var.vm_platform

  resources {
    cores         = var.vm_cores
    memory        = var.vm_memory
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    disk_id = yandex_compute_disk.ai_domain_boot_disk.id
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.ai_domain_subnet.id
    security_group_ids = [yandex_vpc_security_group.ai_domain_sg.id]
    nat                = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }
}

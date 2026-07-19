locals {

  hosts = {

    bastion = {
      nat = true
    }

    clickhouse = {
      nat = false
    }

    vector = {
      nat = false
    }

    lighthouse = {
      nat = false
    }

  }

}

resource "yandex_compute_instance" "vm" {

  for_each    = local.hosts
  name        = each.key
  platform_id = "standard-v1"

  resources {
    cores  = 2
    memory = 2
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = 10
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet.id
    nat       = each.value.nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key)}"
  }
}
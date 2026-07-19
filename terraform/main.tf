resource "local_file" "inventory" {
  filename = "../inventory/prod.yml"
  content = templatefile(
    "${path.module}/inventory.tpl",
    {
      bastion_ip    = yandex_compute_instance.vm["bastion"].network_interface[0].nat_ip_address
      clickhouse_ip = yandex_compute_instance.vm["clickhouse"].network_interface[0].ip_address
      vector_ip     = yandex_compute_instance.vm["vector"].network_interface[0].ip_address
      lighthouse_ip = yandex_compute_instance.vm["lighthouse"].network_interface[0].ip_address
    }
  )
}
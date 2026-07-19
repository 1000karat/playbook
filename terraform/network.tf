############################
# Сеть
############################
resource "yandex_vpc_network" "network" {
  name = "network"
}

resource "yandex_vpc_gateway" "nat_gateway" {
  name = "nat"

  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "private" {
  name       = "private-route"
  network_id = yandex_vpc_network.network.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = ["10.10.10.0/24"]

  route_table_id = yandex_vpc_route_table.private.id
}

terraform {
  required_version = ">=1.4"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.181.0"
    }

    local = {
      source = "hashicorp/local"
    }
  }
}
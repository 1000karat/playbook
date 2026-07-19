variable "service_account_key_file" {
  description = "Path to service account key JSON file"
  type        = string
}

variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "image_id" {
  default = "fd8dcjve5vsdhbqs6nqj"
}

variable "ssh_public_key" {
  type = string
}

variable "ssh_user" {
  default = "ubuntu"
}





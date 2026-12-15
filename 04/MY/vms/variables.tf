###cloud vars

variable "public_key" {
  type        = string
  description = "SSH public key for VM access"
}

variable "token" {
  type        = string
  description = "Yandex Cloud OAuth or IAM token"
}

variable "cloud_id" {
  type        = string
  description = "Yandex Cloud ID"
}

variable "folder_id" {
  type        = string
  description = "Yandex Cloud Folder ID"
}

variable "default_zone" {
  type    = string
  default = "ru-central1-a"
}

variable "image_family" {
  type    = string
  default = "ubuntu-2004-lts"
}

variable "subnet_a_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "ip_address" {
  type        = string
  description = "ip-адрес"

  validation {
    condition     = can(cidrhost("${var.ip_address}/32", 0))
    error_message = "Значение должно быть корректным IP-адресом."
  }
}

variable "ip_list" {
  type        = list(string)
  description = "список ip-адресов"

  validation {
    condition = alltrue([
      for ip in var.ip_list : can(cidrhost("${ip}/32", 0))
    ])
    error_message = "Все элементы списка должны быть корректными IP-адресами."
  }
}

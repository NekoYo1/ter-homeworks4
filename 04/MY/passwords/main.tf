terraform {
  required_providers {}
  required_version = "~>1.12.0"
}

locals {
  vms = ["marketing-vm", "analytics-vm"]
}


resource "random_password" "input_vms" {
  for_each=toset(local.vms)
  length = 16
}


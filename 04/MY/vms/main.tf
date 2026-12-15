module "vpc_dev" {
  source   = "./modules/vpc"
  env_name = "develop"
  zone     = var.default_zone
  cidr     = [var.subnet_a_cidr]
}

data "template_file" "cloudinit" {
  template = file("./cloud-init.yml")
  vars = {
    ssh_public_key = var.public_key
  }
}

module "marketing_vm" {
	source = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=0f41ce711a18cd1a0cb037f21ab3c4acc9257c88"
  providers = {
    yandex = yandex
  }

  env_name       = "marketing"
  network_id     = module.vpc_dev.subnet.network_id
  subnet_zones   = [module.vpc_dev.subnet.zone]
  subnet_ids     = [module.vpc_dev.subnet.id]
  instance_name  = "marketing-vm"
  instance_count = 1
  image_family   = var.image_family
  public_ip      = false

  preemptible = true

  labels = {
    project = "marketing"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered
    serial-port-enable = 1
  }
}

module "analytics_vm" {
	source = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=0f41ce711a18cd1a0cb037f21ab3c4acc9257c88"
  providers = {
    yandex = yandex
  }

  env_name       = "analytics"
  network_id     = module.vpc_dev.subnet.network_id
  subnet_zones   = [module.vpc_dev.subnet.zone]
  subnet_ids     = [module.vpc_dev.subnet.id]
  instance_name  = "analytics-vm"
  instance_count = 1
  image_family   = var.image_family
  public_ip      = false

  preemptible = true

  labels = {
    project = "analytics"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered
    serial-port-enable = 1
  }
}

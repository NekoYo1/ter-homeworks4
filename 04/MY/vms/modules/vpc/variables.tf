variable "env_name" {
  type        = string
  description = "Environment name (used as network name)"
}

variable "zone" {
  type        = string
  description = "Availability zone for the subnet"
}

variable "cidr" {
  type        = list(string)
  description = "CIDR blocks for the subnet"
}

variable "name" {
  type    = string
  default = null
}

variable "environment" {
  type    = string
  default = null
}

variable "vpc_cidr_block" {
  type    = string
  default = null
}

variable "vpc_availability_zones" {
  type    = list(string)
  default = null
}

variable "vpc_public_subnets_cidr_blocks" {
  type    = list(string)
  default = null
}

variable "vpc_private_subnets_cidr_blocks" {
  type    = list(string)
  default = null
}

variable "vpc_default_network_acl_ingress" {
  type    = list(map(string))
  default = null
}

variable "enable_ipv6" {
  type    = bool
  default = false
}

variable "public_subnet_assign_ipv6_address_on_creation" {
  type    = bool
  default = false
}

variable "private_subnet_assign_ipv6_address_on_creation" {
  type    = bool
  default = false
}

variable "public_subnet_ipv6_prefixes" {
  type    = list(string)
  default = null
}

variable "private_subnet_ipv6_prefixes" {
  type    = list(string)
  default = null
}

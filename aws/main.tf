provider "aws" {
  region = var.aws_region
  assume_role {
    role_arn = var.aws_role_arn
  }
}

module "vpc" {
  source = "./modules/vpc"

  name                                           = var.name
  environment                                    = var.environment
  vpc_cidr_block                                 = "172.17.0.0/16"
  vpc_availability_zones                         = ["${var.aws_region}a", "${var.aws_region}b", "${var.aws_region}c"]
  vpc_public_subnets_cidr_blocks                 = ["172.17.1.0/24", "172.17.2.0/24", "172.17.3.0/24"]
  vpc_private_subnets_cidr_blocks                = ["172.17.253.0/24", "172.17.254.0/24", "172.17.255.0/24"]
  enable_ipv6                                    = true
  public_subnet_assign_ipv6_address_on_creation  = true
  private_subnet_assign_ipv6_address_on_creation = true
  public_subnet_ipv6_prefixes                    = [0, 1, 2]
  private_subnet_ipv6_prefixes                   = [3, 4, 5]
  vpc_default_network_acl_ingress = [
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 22,
      "protocol" : "tcp",
      "rule_no" : 100,
      "to_port" : 22
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 53,
      "protocol" : "tcp",
      "rule_no" : 101,
      "to_port" : 53
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 53,
      "protocol" : "udp",
      "rule_no" : 102,
      "to_port" : 53
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 80,
      "protocol" : "tcp",
      "rule_no" : 103,
      "to_port" : 80
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 443,
      "protocol" : "tcp",
      "rule_no" : 104,
      "to_port" : 443
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 1024,
      "protocol" : "tcp",
      "rule_no" : 105,
      "to_port" : 65535
    },
    {
      "action" : "allow",
      "cidr_block" : "0.0.0.0/0",
      "from_port" : 1024,
      "protocol" : "udp",
      "rule_no" : 106,
      "to_port" : 65535
    }
  ]
}

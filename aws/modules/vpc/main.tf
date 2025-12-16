module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${var.name}-${var.environment}-vpc"
  cidr = var.vpc_cidr_block

  azs                           = var.vpc_availability_zones
  public_subnets                = var.vpc_public_subnets_cidr_blocks
  private_subnets               = var.vpc_private_subnets_cidr_blocks
  map_public_ip_on_launch       = true
  manage_default_network_acl    = true
  manage_default_security_group = false
  default_network_acl_name      = "${var.name}-${var.environment}-vpc-default-network-acl"
  default_network_acl_ingress   = var.vpc_default_network_acl_ingress

  enable_ipv6                                    = var.enable_ipv6
  public_subnet_assign_ipv6_address_on_creation  = var.public_subnet_assign_ipv6_address_on_creation
  private_subnet_assign_ipv6_address_on_creation = var.private_subnet_assign_ipv6_address_on_creation
  public_subnet_ipv6_prefixes                    = var.public_subnet_ipv6_prefixes
  private_subnet_ipv6_prefixes                   = var.private_subnet_ipv6_prefixes

  enable_dns_hostnames = true
  enable_dns_support   = true
  enable_nat_gateway   = var.environment == "dev" ? false : true
  single_nat_gateway   = true

  tags = {
    Name        = "${var.name}-${var.environment}-vpc"
    Environment = var.environment
    Project     = var.name
  }

  manage_default_route_table = true
  default_route_table_tags = {
    Name = "${var.name}-${var.environment}-vpc-default-route-table"
  }
  public_route_table_tags = {
    Name = "${var.name}-${var.environment}-vpc-public-route-table"
  }
  public_subnet_tags = {
    Name = "${var.name}-${var.environment}-vpc-public-subnet"
  }
  private_subnet_tags = {
    Name = "${var.name}-${var.environment}-vpc-private-subnet"
  }
}

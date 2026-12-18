data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, var.cant_az)

  private_subnets  = [for i, az in locals.azs : cidrsubnet(var.vpc_cidr, 8, i + 1)]
  public_subnets   = [for i, az in locals.azs : cidrsubnet(var.vpc_cidr, 8, i + 10)]
  database_subnets = [for i, az in locals.azs : cidrsubnet(var.vpc_cidr, 8, i + 20)]
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "blogtech-vpc"

  cidr = var.cidr

  azs              = locals.azs
  private_subnets  = locals.private_subnets
  public_subnets   = locals.public_subnets
  database_subnets = locals.database_subnets

  enable_nat_gateway = false

  tags = {
    terraform   = "true"
    Environment = var.environment
  }
}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = module.vpc.vpc_id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = module.vpc.private_route_table_ids

  tags = {
    Name = "blogtech-s3-endpoint"
  }
}
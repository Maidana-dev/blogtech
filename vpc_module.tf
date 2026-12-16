data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)

  private_subnets = [for i, az in locals.azs : cidrsubnet(var.vpc_cidr, 8, i + 1)]
  public_subnets  = [for i, az in locals.azs : cidrsubnet(var.vpc_cidr, 8, i + 10)]
}

module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "blogtech-vpc"

  cidr = "10.0.0.0/16"

  azs             = locals.azs
  private_subnets = locals.private_subnets
  public_subnets  = locals.public_subnets

  enable_nat_gateway = false

  tags = {
    terraform = "true"
    Environment = var.environment
  }
}
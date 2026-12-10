locals {
  public_subnet_cidr  = [for i in range(0, 255, 2) : cidrsubnet(var.vpc_cidr, 8, i)]
  private_subnet_cidr = [for i in range(1, 255, 2) : cidrsubnet(var.vpc_cidr, 8, i)]
}

locals {
  public_subnet_cidr_block  = var.auto_create_public_subnet_cidr ? local.public_subnet_cidr : var.manual_public_subnet_cidr
  private_subnet_cidr_block = var.auto_create_private_subnet_cidr ? local.private_subnet_cidr : var.manual_private_subnet_cidr
}

locals {
  security_groups = {
    public_sg = {
      name        = "${var.name_prefix}-public-security-group"
      description = "${var.name_prefix}-public-security-group"
      tags = {
        Name = "${var.name_prefix}-public-security-group"
      }
      ingress = {
        ssh = {
          from_port   = 22
          to_port     = 22
          protocol    = "tcp"
          cidr_blocks = [var.ssh_access_ip]
        }
      }
    }
  }
}


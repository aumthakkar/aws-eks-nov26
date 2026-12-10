variable "vpc_cidr" {}
variable "name_prefix" {}
variable "aws_region" {}

variable "public_subnet_count" {}
variable "auto_create_public_subnet_cidr" {}
variable "manual_public_subnet_cidr" {}

variable "private_subnet_count" {}
variable "auto_create_private_subnet_cidr" {}
variable "manual_private_subnet_cidr" {}

variable "ssh_access_ip" {}

# EKS Cluster Variables

variable "eks_cluster_version" {}
variable "cluster_service_ipv4_cidr" {}

variable "eks_endpoint_private_access" {}
variable "eks_endpoint_public_access" {}
variable "eks_cluster_public_access_cidrs" {}

# £KS Nodegroup variables

variable "node_group_ami_type" {}
variable "node_group_capacity_type" {}
variable "node_group_instance_types" {}
variable "node_group_disk_size" {}

variable "desired_node_group_size" {}
variable "max_node_group_size" {}
variable "min_node_group_size" {}
variable "max_unavailable_node_group_percentage" {}

# EKS Addon variables

variable "create_ebs_csi_driver" {}
variable "create_efs_csi_driver" {}
variable "create_cw-obs-agent" {}
variable "create_load_balancer_controller" {}

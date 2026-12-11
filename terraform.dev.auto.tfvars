vpc_cidr    = "10.0.0.0/16"
name_prefix = "pht-dev"
aws_region  = "eu-north-1"

public_subnet_count             = 2
private_subnet_count            = 2
auto_create_public_subnet_cidr  = true
auto_create_private_subnet_cidr = true
manual_public_subnet_cidr       = []
manual_private_subnet_cidr      = []

ssh_access_ip = "176.254.177.145/32"

eks_cluster_version       = "1.35"
cluster_service_ipv4_cidr = "172.20.0.0/16"

eks_endpoint_private_access = true
eks_endpoint_public_access = true
eks_cluster_public_access_cidrs = ["0.0.0.0/0"]

node_group_ami_type       = "AL2023_ARM_64_STANDARD"
node_group_capacity_type  = "ON_DEMAND"
node_group_instance_types = ["t4g.medium"]
node_group_disk_size      = 20

desired_node_group_size               = 1
max_node_group_size                   = 2
min_node_group_size                   = 1
max_unavailable_node_group_percentage = 50

create_ebs_csi_driver           = true
create_efs_csi_driver           = true
create_cw-obs-agent             = true
create_load_balancer_controller = true





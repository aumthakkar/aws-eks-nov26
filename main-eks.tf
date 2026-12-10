resource "aws_eks_cluster" "my_eks_cluster" {
  name = "${var.name_prefix}-eks-cluster"

  access_config {
    authentication_mode = "API"
  }

  role_arn = aws_iam_role.my_cluster_role.arn
  version  = var.eks_cluster_version

  vpc_config {
    endpoint_private_access = var.eks_endpoint_private_access
    endpoint_public_access  = var.eks_endpoint_public_access

    public_access_cidrs = var.eks_cluster_public_access_cidrs
    subnet_ids = aws_subnet.my_private_subnets[*].id
  }

  enabled_cluster_log_types = [
    "api", "audit", "authenticator", "controllerManager", "scheduler"
  ]

  kubernetes_network_config {
    service_ipv4_cidr = var.cluster_service_ipv4_cidr
  }

}

resource "aws_eks_node_group" "my_eks_nodegroup" {
  cluster_name = aws_eks_cluster.my_eks_cluster.name

  node_group_name = "${var.name_prefix}-eks-node-group"
  node_role_arn   = aws_iam_role.my_node_group_role.arn

  subnet_ids = aws_subnet.my_private_subnets[*].id

  ami_type       = var.node_group_ami_type
  capacity_type  = var.node_group_capacity_type
  instance_types = var.node_group_instance_types
  disk_size      = var.node_group_disk_size


  scaling_config {
    desired_size = var.desired_node_group_size
    max_size     = var.max_node_group_size
    min_size     = var.min_node_group_size
  }

  update_config {
    max_unavailable_percentage = var.max_unavailable_node_group_percentage
  }

  depends_on = [
    aws_iam_role_policy_attachment.my_eks_AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.my_eks_AmazonEKS_CNI_Policy,
    aws_iam_role_policy_attachment.my_eks_AmazonEC2ContainerRegistryReadOnly
  ]
}

  
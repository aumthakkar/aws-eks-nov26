data "aws_eks_addon_version" "my_pod_identity_addon_latest" {
  addon_name = "eks-pod-identity-agent"

  kubernetes_version = aws_eks_cluster.my_eks_cluster.version
  most_recent        = true

}

resource "aws_eks_addon" "my_pod_identity_agent" {
  cluster_name = aws_eks_cluster.my_eks_cluster.name

  addon_name    = "eks-pod-identity-agent"
  addon_version = data.aws_eks_addon_version.my_pod_identity_addon_latest.version

  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "PRESERVE"

  configuration_values = null

  tags = {
    Name = "${var.name_prefix}-pod-identity-agent"
  }

  depends_on = [
    aws_eks_node_group.my_eks_nodegroup
  ]
}

data "aws_eks_addon_version" "my_ebs_csi_driver_latest" {
  count = var.create_ebs_csi_driver ? 1 : 0

  addon_name = "aws-ebs-csi-driver"

  kubernetes_version = aws_eks_cluster.my_eks_cluster.version
  most_recent        = true
}

resource "aws_eks_addon" "my_ebs_csi_driver" {
  count = var.create_ebs_csi_driver ? 1 : 0

  cluster_name = aws_eks_cluster.my_eks_cluster.name
  namespace_config {
    namespace = "kube-system"
  }

  addon_name    = "aws-ebs-csi-driver"
  addon_version = data.aws_eks_addon_version.my_ebs_csi_driver_latest[count.index].version

  resolve_conflicts_on_update = "PRESERVE"
  resolve_conflicts_on_create = "OVERWRITE"

  pod_identity_association {
    role_arn        = aws_iam_role.my_ebs_csi_driver_role[count.index].arn
    service_account = "ebs-csi-controller-sa"
  }

  configuration_values = null

  tags = {
    Name = "${var.name_prefix}-ebs-csi-driver-addon"
  }

  depends_on = [
    aws_eks_addon.my_pod_identity_agent,
    aws_iam_role_policy_attachment.eks_AmazonEBSCSIDriverEKSClusterScopedPolicy
  ]
}



data "aws_eks_addon_version" "my_cw_obs_agent_latest" {
  count = var.create_cw-obs-agent ? 1 : 0

  addon_name = "amazon-cloudwatch-observability"

  kubernetes_version = aws_eks_cluster.my_eks_cluster.version
  most_recent        = true
}

resource "aws_eks_addon" "my_cw_obs_agent_latest" {
  count = var.create_cw-obs-agent ? 1 : 0

  cluster_name = aws_eks_cluster.my_eks_cluster.name
  namespace_config {
    namespace = "kube-system"
  }

  addon_name    = "amazon-cloudwatch-observability"
  addon_version = data.aws_eks_addon_version.my_cw_obs_agent_latest[count.index].version

  resolve_conflicts_on_update = "PRESERVE"
  resolve_conflicts_on_create = "OVERWRITE"

  pod_identity_association {
    role_arn        = aws_iam_role.my_cw_obs_iam_role[count.index].arn
    service_account = "cloudwatch-agent"
  }

  configuration_values = null

  tags = {
    Name = "${var.name_prefix}-cw-obs-agent-addon"
  }

  depends_on = [
    aws_eks_addon.my_pod_identity_agent,
    aws_iam_role_policy_attachment.eks_AWSXrayWriteOnlyAccess,
    aws_iam_role_policy_attachment.eks_CloudWatchAgentServerPolicy
  ]
}

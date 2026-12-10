data "http" "my_lbc_iam_policy" {
  url = "https://raw.githubusercontent.com/kubernetes-sigs/aws-load-balancer-controller/v3.7.1/docs/install/iam_policy.json"

  request_headers = {
    Accept = "application/json"
  }
}

resource "aws_iam_policy" "my_lbc_iam_policy" {
  count = var.create_load_balancer_controller ? 1 : 0

  name        = "${var.name_prefix}-lbc-iam-policy"
  description = "${var.name_prefix}-lbc-iam-policy"

  policy = data.http.my_lbc_iam_policy.response_body
  path   = "/"

  tags = {
    Name = "${var.name_prefix}-lbc-iam-policy"
  }
}

resource "aws_iam_role" "my_lbc_iam_role" {
  count = var.create_load_balancer_controller ? 1 : 0

  name = "${var.name_prefix}-lbc-iam-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
        Effect = "Allow"
        Sid    = "LoadBalancerIAMRole"
        Principal = {
          Service = "pods.eks.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    tag-key = "${var.name_prefix}-lbc-iam-role"
  }

}

resource "aws_iam_role_policy_attachment" "my_lbc_iam_role_policy_attachment" {
  count = var.create_load_balancer_controller ? 1 : 0

  role       = aws_iam_role.my_lbc_iam_role[count.index].name
  policy_arn = aws_iam_policy.my_lbc_iam_policy[count.index].arn
}

resource "aws_eks_pod_identity_association" "my_lbc_pod_identity_association" {
  count = var.create_load_balancer_controller ? 1 : 0

  cluster_name = aws_eks_cluster.my_eks_cluster.name
  namespace    = "kube-system"

  role_arn        = aws_iam_role.my_lbc_iam_role[count.index].arn
  service_account = "aws-load-balancer-controller"

  tags = {
    Name = "${var.name_prefix}-lbc-pod-identity-association"
  }
}
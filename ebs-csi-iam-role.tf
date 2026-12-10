resource "aws_iam_role" "my_ebs_csi_driver_role" {
  count = var.create_ebs_csi_driver ? 1 : 0

  name = "${var.name_prefix}-ebs-csi-driver-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
        Effect = "Allow"
        Sid    = "EBSCSIIAMRole"
        Principal = {
          Service = "pods.eks.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    tag-key = "${var.name_prefix}-ebs-csi-driver-role"
  }
}

resource "aws_iam_role_policy_attachment" "eks_AmazonEBSCSIDriverEKSClusterScopedPolicy" {
  count = var.create_ebs_csi_driver ? 1 : 0

  role       = aws_iam_role.my_ebs_csi_driver_role[count.index].name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEBSCSIDriverEKSClusterScopedPolicy"
}

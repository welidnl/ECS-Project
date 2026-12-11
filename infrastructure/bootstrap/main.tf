data "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"
}

resource "aws_iam_role" "github_actions" {
  name = "ecs-project-github-actions"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Federated = data.aws_iam_openid_connect_provider.github.arn }
      Action    = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
        }
        StringLike = {
          "token.actions.githubusercontent.com:sub" = "repo:welidnl@138523835/ecs-project@1472140313:*"
        }
      }
    }]
  })
}

locals {
  managed_policies = [
    "AmazonEC2ContainerRegistryFullAccess",
    "AmazonEC2FullAccess",
    "AmazonECS_FullAccess",
    "AmazonRoute53FullAccess",
    "AmazonS3FullAccess",
    "AmazonVPCFullAccess",
    "IAMFullAccess",
  ]
}

resource "aws_iam_role_policy_attachment" "managed" {
  for_each   = toset(local.managed_policies)
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/${each.value}"
}

resource "aws_iam_role_policy" "cloudwatch_logs" {
  name = "cloudwatch-logs-management"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:DeleteLogGroup",
          "logs:PutRetentionPolicy",
          "logs:TagResource",
          "logs:UntagResource",
          "logs:ListTagsForResource"
        ]
        Resource = "arn:aws:logs:*:*:log-group:/ecs/*"
      },
      {
        Effect   = "Allow"
        Action   = "logs:DescribeLogGroups"
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy" "acm" {
  name = "GitHubActionsACM"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    "RoleName" : "ecs-project-github-actions",
    "PolicyName" : "GitHubActionsACM",
    "PolicyDocument" : {
      "Version" : "2012-10-17",
      "Statement" : [
        {
          "Sid" : "AllowACMCertificates",
          "Effect" : "Allow",
          "Action" : [
            "acm:RequestCertificate",
            "acm:DescribeCertificate",
            "acm:DeleteCertificate",
            "acm:AddTagsToCertificate",
            "acm:ListTagsForCertificate"
          ],
          "Resource" : "*"
        }
      ]
    }

  })
}

resource "aws_iam_role_policy" "r53" {
  name = "GitHubActionsR53"
  role = aws_iam_role.github_actions.id

  policy = jsonencode({
    "RoleName" : "ecs-project-github-actions",
    "PolicyName" : "GitHubActionsR53",
    "PolicyDocument" : {
      "Version" : "2012-10-17",
      "Statement" : [
        {
          "Sid" : "VisualEditor0",
          "Effect" : "Allow",
          "Action" : [
            "route53:GetChange",
            "route53:ListHostedZones",
            "route53:ChangeResourceRecordSets",
            "route53:ListResourceRecordSetProtections"
          ],
          "Resource" : "*"
        }
      ]
    }
  })
}

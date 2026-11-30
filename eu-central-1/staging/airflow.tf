resource "aws_iam_policy" "mare_viva_staging_policy" {
  name        = "flux-mare-viva-staging-access-policy"
  description = "Allow local Airflow testing for Mare Viva"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ListProjectObjects"
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.federated_flux_staging_bucket.arn
        ]
        Condition = {
          StringLike = {
            "s3:prefix" = [
              "mare-viva-aqua",
              "mare-viva-aqua/*"
            ]
          }
        }
      },
      {
        Sid    = "ProjectObjectAccess"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = [
          "${aws_s3_bucket.federated_flux_staging_bucket.arn}/mare-viva-aqua/*"
        ]
      },
      {
        Sid    = "GlueCatalogAccess"
        Effect = "Allow"
        Action = [
          "glue:GetDatabase",
          "glue:CreateDatabase",
          "glue:GetTable",
          "glue:GetTables",
          "glue:CreateTable",
          "glue:UpdateTable",
          "glue:GetPartition",
          "glue:GetPartitions",
          "glue:CreatePartition",
          "glue:BatchCreatePartition",
          "glue:UpdatePartition"
        ]
        Resource = [
            "arn:aws:glue:eu-central-1:049417293525:catalog",
            "arn:aws:glue:eu-central-1:049417293525:database/mare_viva_historical",
            "arn:aws:glue:eu-central-1:049417293525:table/mare_viva_historical/*"
        ]
        
      }
    ]
  })

  tags = local.common_tags
}

resource "aws_iam_user_policy_attachment" "mare_viva_local_access" {
  user       = "kate_nwankwo"
  policy_arn = aws_iam_policy.mare_viva_staging_policy.arn
}
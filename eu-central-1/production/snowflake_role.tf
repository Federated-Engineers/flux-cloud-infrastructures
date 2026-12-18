resource "aws_iam_role" "flux_snowflake_s3_role" {
  name        = "flux-snowflake-role"
  description = "Allow Snowflake storage integration to assume role for S3 access"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowSnowflakeAssume"
        Effect = "Allow"
        Action = "sts:AssumeRole"
        Principal = {
          AWS = [
            "arn:aws:iam::241227970269:user/gb5b2000-s"

          ]
        }
        Condition = {
          StringEquals = {
            "sts:ExternalId" = [
              "place-holder"

            ]
          }
        }
      }
    ]
  })
}

resource "aws_iam_policy" "flux_snowflake_s3_policy" {
  name        = "flux-snowflake-policy"
  description = "Allow Snowflake to read from S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Read"
        Effect = "Allow"
        Action = [
          "s3:GetBucketLocation",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:::capital-grid-data",
          "arn:aws:s3:::capital-grid-data/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "flux_snowflake_s3_attachment" {
  role       = aws_iam_role.flux_snowflake_s3_role.name
  policy_arn = aws_iam_policy.flux_snowflake_s3_policy.arn
}

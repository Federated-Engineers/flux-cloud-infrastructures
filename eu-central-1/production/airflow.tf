resource "aws_iam_policy" "airflow_policy" {
  name        = "flux-airflow-access-policy"
  description = "Allow Airflow to access aws resources"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:List*",
          "s3:*Object*"
        ]
        Effect = "Allow"
        Resource = [
          "arn:aws:s3:::federated-flux-staging-bucket",
          "arn:aws:s3:::federated-flux-staging-bucket/*",
          "arn:aws:s3:::nrc-logistics-raw",
          "arn:aws:s3:::nrc-logistics-raw/*",
        ]
      },
      {
        Sid    = "ReadSSMParameters"
        Effect = "Allow"
        Action = [
          "ssm:GetParameter",
          "ssm:GetParameters"
        ]
        Resource = [
          "arn:aws:ssm:eu-central-1:049417293525:parameter/production/google-service-account/credentials",
        ]
      },

      {
        Sid    = "GlueActions"
        Effect = "Allow"
        Action = [
          "glue:*"
        ]
        Resource = ["*"]
      }
    ]
  })
}

resource "aws_iam_policy" "airflow_ecs_policy" {
  name        = "flux-airflow-ecs-policy"
  description = "Allow all flux Data Engineer Airflow users to run ECS dbt tasks"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "RunECSTasks"
        Effect = "Allow"
        Action = [
          "ecs:RunTask",
          "ecs:DescribeTasks",
          "ecs:DescribeTaskDefinition",
          "ecs:DescribeClusters",
          "ecs:ListTasks",
          "logs:GetLogEvents"
        ]
        Resource = ["*"]
      },
      {
        Sid    = "ReadSSMParameters"
        Effect = "Allow"
        Action = [
          "ssm:GetParameter",
          "ssm:GetParameters"
        ]
        Resource = [
          "arn:aws:ssm:eu-central-1:049417293525:parameter/production/flux/snowflake/capital-grid/*"
        ]
      },
      {
        Sid    = "PassTaskRoles"
        Effect = "Allow"
        Action = [
          "iam:PassRole"
        ]
        Resource = [
          aws_iam_role.ecs_task_execution_role.arn
        ]
      }
    ]
  })
}

resource "aws_iam_group_policy_attachment" "flux_ecs_group_access" {
  group      = "flux-data-engineers"
  policy_arn = aws_iam_policy.airflow_ecs_policy.arn
}
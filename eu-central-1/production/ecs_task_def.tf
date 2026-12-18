resource "aws_ecs_task_definition" "flux_capital_grid_dbt" {
  family                   = "flux-capital-grid-dbt-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 512
  memory                   = 1024
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn


  container_definitions = jsonencode([
    {
      name      = "capital-grid-dbt"
      image     = "${aws_ecr_repository.flux_capital_grid_dbt.repository_url}:${var.image_tag}" 
      essential = true

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          awslogs-group         = aws_cloudwatch_log_group.flux_capital_grid_dbt_logs.name
          awslogs-region        = "eu-central-1"
          awslogs-stream-prefix = "ecs"
        }
      }

      environment = [
        { name : "account_name", value : "CMJYLDR-MI45688" },
        { name : "database", value : "CAPITAL_GRID_PROD_DB" },
        { name : "user", value : "DBT_PROD_USER" },
        { name : "role", value : "CAPITAL_GRID_PROD_ROLE" },
        { name : "warehouse", value : "CAPITAL_GRID_PROD_WH" },
        { name : "schema", value : "SILVER" }
      ]

      secrets = [
        {
          name      = "CAPITAL_GRID_PROJECT_PASSWORD"
          valueFrom = data.aws_ssm_parameter.flux_capital_grid_snowflake_password.arn
        }
      ]
    }
  ])

  tags = merge(local.common_tags,
    { Name = "flux-capital-grid-dbt-task" }
  )
}

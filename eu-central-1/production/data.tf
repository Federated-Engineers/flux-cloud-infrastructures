data "aws_iam_policy" "ecs_task_execution" {
  arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

data "aws_ssm_parameter" "flux_capital_grid_snowflake_password" {
  name = "/production/flux/snowflake/capital-grid/dbt_user_password"
}


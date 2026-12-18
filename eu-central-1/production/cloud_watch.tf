resource "aws_cloudwatch_log_group" "flux_capital_grid_dbt_logs" {
  name = "flux-capital-grid-dbt-logs"

  tags = merge(
    local.common_tags,
    {
      Name = "flux-capital-grid-dbt-logs"

    }
  )
  retention_in_days = 30
}
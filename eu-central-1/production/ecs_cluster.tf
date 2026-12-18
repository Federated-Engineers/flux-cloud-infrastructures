resource "aws_ecs_cluster" "flux_capital_grid" {
  name = "flux-capital-grid-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(
    local.common_tags,
    {
      Name = "flux-capital-grid-cluster"

    }
  )
}
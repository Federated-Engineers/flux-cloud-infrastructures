module "capital_grid_tfstate" {
  source = "../modules/s3-bucket"

  environment     = var.environment
  service         = "Terraform"
  team            = "flux"
  versioning      = "Enabled"
  bucket-use-case = "capital-grid-tfstate"
}
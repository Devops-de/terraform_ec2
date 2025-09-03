provider "aws" {
  region = var.aws_region
}

terraform {
    backend "s3" {
      encrypt = true
      bucket = "pankaj-terraform-statefile"
      dynamodb_table = "terraform-state-lock-table"
      key = "it/infra/terraform.tfstate"
      region = "eu-central-1"
  }
}
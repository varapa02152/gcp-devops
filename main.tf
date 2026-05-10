terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

provider "google" {
  project = var.billing_project_id
  region  = var.region
}

module "project" {
  source = "./modules/project"

  project_name        = var.project_name
  project_id_prefix   = var.project_id_prefix
  organization_id     = var.organization_id
  billing_account_id  = var.billing_account_id
}

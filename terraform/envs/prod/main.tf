terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
module "vpc" {
  source = "../../modules/vpc"
  region = var.region
}
module "gke" {
  source     = "../../modules/gke"
  project_id = var.project_id
  region     = var.region
  network    = module.vpc.network_id
  subnetwork = module.vpc.subnet_id
}
module "artifact_registry" {
  source = "../../modules/artifact-registry"
  region = var.region
}
module "iam" {
  source     = "../../modules/iam"
  project_id = var.project_id
}

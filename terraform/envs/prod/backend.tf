terraform {
  backend "gcs" {
    bucket  = "my-project-95-480908-tf-state"
    prefix  = "backend-gke/prod"
  }
}

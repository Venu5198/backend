resource "google_artifact_registry_repository" "this" {
  location      = var.region
  repository_id = "backend"
  description   = "Docker images for backend API"
  format        = "DOCKER"
}

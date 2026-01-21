resource "google_service_account" "backend_runtime" {
  account_id   = "backend-runtime"
  display_name = "Backend runtime service account"
}

resource "google_service_account" "github_cicd" {
  account_id   = "github-cicd"
  display_name = "GitHub Actions CI/CD"
}
resource "google_project_iam_member" "artifact_push" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.github_cicd.email}"
}

resource "google_project_iam_member" "gke_deploy" {
  project = var.project_id
  role    = "roles/container.developer"
  member  = "serviceAccount:${google_service_account.github_cicd.email}"
}

resource "google_service_account_iam_member" "workload_identity_binding" {
  service_account_id = google_service_account.backend_runtime.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "serviceAccount:${var.project_id}.svc.id.goog[backend/backend-sa]"
}
resource "google_service_account_iam_member" "github_oidc" {
  service_account_id = google_service_account.github_cicd.name
  role               = "roles/iam.workloadIdentityUser"
  member = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github.name}/attribute.repository/Venu5198/backend"
}

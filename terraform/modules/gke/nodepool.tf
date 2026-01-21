resource "google_container_node_pool" "primary" {
  name       = "primary-pool"
  cluster    = google_container_cluster.this.name
  location   = var.region
  node_count = 2

  node_config {
    machine_type = "e2-medium"

    disk_type    = "pd-standard"
    disk_size_gb = 50

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

    labels = {
      role = "backend"
    }
  }
}

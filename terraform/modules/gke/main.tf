resource "google_container_cluster" "this" {
  name     = "backend-gke"
  location = var.region

  network    = var.network
  subnetwork = var.subnetwork

  remove_default_node_pool = true
  initial_node_count       = 1

  # 🔴 THIS BLOCK IS THE KEY FIX
  node_config {
    disk_type    = "pd-standard"
    disk_size_gb = 50
  }

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = false
    master_ipv4_cidr_block  = "172.16.0.0/28"
  }

  ip_allocation_policy {}
}

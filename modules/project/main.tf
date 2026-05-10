resource "random_id" "suffix" {
  byte_length = 4
}

resource "google_project" "this" {
  name            = var.project_name
  project_id      = "${var.project_id_prefix}-${random_id.suffix.hex}"
  org_id          = var.organization_id
  billing_account = var.billing_account_id
}

resource "google_project_service" "serviceusage" {
  project = google_project.this.project_id
  service = "serviceusage.googleapis.com"
}

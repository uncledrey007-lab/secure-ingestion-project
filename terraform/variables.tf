variable "project_id" {
  description = "GCP Project ID for secure document ingestion"
  type        = string
}

variable "region" {
  description = "Primary EU region (Hamina, Finland)"
  type        = string
  default     = "europe-north1"
}

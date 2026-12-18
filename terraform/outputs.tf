output "secure_bucket_uri" {
  description = "Zero-trust GCS document ingestion bucket URI"
  value       = "gs://${google_storage_bucket.secure_docs_ingest.name}"
}

output "audit_dataset_id" {
  description = "BigQuery audit dataset ID in europe-north1"
  value       = google_bigquery_dataset.ingestion_audit.dataset_id
}

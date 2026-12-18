# Architectural Decision Records (ADR)

**Author:** Dare Clement, O. | MarTech, Cloud & Systems Architect

## ADR-001: Uniform Bucket-Level Access & Enforced Public Access Prevention
* **Decision:** Disable legacy object-level ACLs (`uniform_bucket_level_access = true`) and enforce org-wide public access prevention on the GCS ingestion bucket.
* **Trade-Off:** Eliminates accidental public object exposure and centralizes all document permissions under IAM conditions.

## ADR-002: Automated Storage Class Lifecycle Tiering vs. Static Standard Storage
* **Decision:** Transition ingested documents from Standard to Nearline at 30 days, Coldline at 90 days, and purge expired records at 365 days.
* **Trade-Off:** Minimum storage duration fees apply on early deletion, offset by up to 75% long-term storage cost savings and automated GDPR retention compliance.

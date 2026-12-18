![Security & IaC Validation](https://github.com/uncledrey007-lab/secure-ingestion-project/actions/workflows/ci.yml/badge.svg?branch=main)

# Secure & Cost-Optimized GCS Document Ingestion Pipeline

**Author:** Dare Clement, O. | MarTech, Cloud & Systems Architect ([LinkedIn](https://https://linkedin.com/in/uncledrey007) · [Portfolio](https://uncledrey.com))  
**Primary Cloud:** Google Cloud Platform (GCP) | **Region:** `europe-north1` (Hamina, Finland)

```mermaid
flowchart LR
    DOC["Enterprise Document Upload"] --> GCS["GCS Zero-Trust Bucket (UBLA + PAP Enforced)"]
    GCS -->|"object.finalize"| EA["Eventarc Trigger"] --> CRF["Cloud Run / DLP Inspection"]
    CRF --> BQ["BigQuery Audit Metadata (europe-north1)"]
    GCS -->|"30d / 90d / 365d"| LC["Automated Nearline -> Coldline -> Purge Lifecycle"]
```

## 1. Business Outcomes & 3-Pillar Value Framework
* **Zero-Trust Storage Perimeter:** Enforces Uniform Bucket-Level Access (UBLA), Public Access Prevention, and object versioning in `europe-north1`.
* **FinOps Lifecycle Tiering (`-75% Cold Storage Cost`):** Automatically transitions documents through Standard -> Nearline (30d) -> Coldline (90d) -> Delete (365d) via `lifecycle.json` and Terraform rules.
* **Automated Event-Driven Processing:** Replaces polling scripts with `object.finalize` triggers and BigQuery metadata auditing.

## 2. Repository Structure & Tooling
* **`terraform/`:** Declarative zero-trust GCS bucket, lifecycle policies, and BigQuery audit dataset (`main.tf`, `variables.tf`, `outputs.tf`).
* **`deploy-pipeline.sh` & `lifecycle.json`:** CLI deployment automation and standalone GCS bucket lifecycle policy JSON.
* **`docs/ADR.md`:** Architectural Decision Records detailing IAM perimeter enforcement and FinOps retention tiers.

## 3. Bottlenecks & Architectural Trade-Offs
* **ACL Permission Drift:** Replaced legacy per-object GCS ACLs with IAM-only Uniform Bucket-Level Access.
* **Unbounded Storage Growth:** Enforced automated 30/90/365-day lifecycle rules to prevent indefinite Standard-tier spend and enforce GDPR retention limits.

## 4. Well-Architected Self-Assessment (Overall: 4.90 / 5.0)
* **Security & Privacy (5.0 / 5):** UBLA, enforced Public Access Prevention, versioning, and EU data residency.
* **Cost Optimization / FinOps (5.0 / 5):** Automated multi-tier storage transitions and 365-day retention purge.
* **Operational Excellence (4.9 / 5):** Terraform IaC, CLI deployment script, `Makefile` automation, and GitHub Actions CI.
* **Reliability & Sustainability (4.7 / 5):** Multi-zone regional GCS durability (`99.999999999%`) hosted in low-carbon `europe-north1`.

## 5. Quick-Start Deployment
* **Terraform:** Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and run `make validate && make plan`.
* **CLI Script:** Inspect and execute `./deploy-pipeline.sh` for rapid sandbox provisioning.

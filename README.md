# Azure DevSecOps CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=github-actions&logoColor=white)](https://github.com/features/actions)
[![Checkov](https://img.shields.io/badge/Security-Checkov%20%26%20TFSec-blueviolet?style=flat-square)](https://www.checkov.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)

Reusable multi-stage DevSecOps CI/CD pipeline templates for deploying and governing the **Multi-Region (India & USA) Azure 3-Tier Landing Zone**.

## Pipeline Architecture

```mermaid
flowchart LR
    A["PR / Commit"] --> B["Stage 1: Validate & Format"]
    B --> C["Stage 2: Security Scan (Checkov & TFSec)"]
    C --> D["Stage 3: Cost Estimation (Infracost)"]
    D --> E["Stage 4: Manual Approval & Apply"]
    E --> F["Stage 5: Scheduled Drift Detection"]
```

## Repository Structure

```text
azure-devsecops-cicd-pipelines/
├── .github/workflows/
│   └── terraform-devsecops.yml   # Main reusable multi-stage pipeline
├── templates/
│   ├── validate.yml              # terraform fmt & validate
│   ├── security-scan.yml         # Checkov + TFSec SAST
│   ├── cost-estimation.yml       # Infracost diff
│   └── drift-detection.yml       # Nightly drift check
├── scripts/
│   └── validate-tags.ps1         # Enforce mandatory Azure resource tags
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

Reference `.github/workflows/terraform-devsecops.yml` in your Terraform repository or trigger via `workflow_dispatch`.

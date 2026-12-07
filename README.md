# Azure DevSecOps CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-DevSecOps-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Checkov](https://img.shields.io/badge/Checkov-IaC_Security-00C853?style=for-the-badge)](https://www.checkov.io/)
[![Infracost](https://img.shields.io/badge/Infracost-FinOps-7B42BC?style=for-the-badge)](https://www.infracost.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

Reusable multi-stage DevSecOps CI/CD pipeline templates designed for the **Shared Services (`DevOps Tools Resources Group`)** and **Security (`Security Center`)** Landing Zone architecture.

## Pipeline Architecture

```mermaid
flowchart LR
    A[Commit / PR] --> B[Stage 1: Validate]
    B --> C[Stage 2: Security Scan]
    C --> D[Stage 3: Cost Estimation]
    D --> E[Stage 4: Apply]
    E --> F[Stage 5: Drift Detection]
```

## Repository Structure

```text
azure-devsecops-pipelines/
├── .github/workflows/
│   └── terraform-devsecops.yml   # 5-stage reusable DevSecOps pipeline
├── scripts/
│   └── check-drift.ps1           # Scheduled Terraform drift detection script
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
# Run local validation before pushing
terraform fmt -check -recursive
terraform validate
checkov -d .
```

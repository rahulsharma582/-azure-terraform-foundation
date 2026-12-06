# Azure Terraform Foundation

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform) ![Azure](https://img.shields.io/badge/Microsoft_Azure-Cloud-0078D4?logo=microsoftazure) ![Status](https://img.shields.io/badge/status-reference_implementation-blue)

Reusable Terraform patterns for Azure infrastructure based on hands-on topics explored in this portfolio: resource groups, virtual networks/subnets, AKS, PostgreSQL Flexible Server, private DNS, monitoring and security controls.

> **Scope:** Reference implementation and portfolio blueprint. Validate quotas, provider versions, naming, network ranges, access model and regional availability before applying. This repository does not claim that these examples are deployed in production.

## Architecture

```mermaid
flowchart TD
  CFG[Environment configuration] --> TF[Terraform root module]
  TF --> RG[Resource groups]
  TF --> NET[Virtual network and subnet]
  NET --> AKS[AKS cluster]
  NET --> DB[PostgreSQL Flexible Server]
  DB --> DNS[Private DNS zone]
  TF --> MON[Azure Monitor diagnostics]
  TF --> SEC[RBAC and policy controls]
```

## Layout

```text
.
├── modules/
│   ├── resource-group/
│   ├── networking/
│   ├── aks/
│   ├── postgres-flexible-server/
│   └── monitoring/
├── environments/
│   ├── dev/
│   ├── uat/
│   └── prod/
├── examples/
├── .gitignore
└── README.md
```

## Standards

- Use a secured Azure Storage backend with blob locking and restricted data-plane access.
- Prefer workload identity federation/OIDC over long-lived client secrets.
- Commit `.terraform.lock.hcl`; never commit state files, `.terraform/`, credentials or real `.tfvars` files.
- Use separate state keys and protected approvals per environment.
- Apply least-privilege RBAC and private connectivity where needed.

## Quick start

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -var-file="environments/dev/terraform.tfvars.example"
```

Copy the example variables file to a local ignored `.tfvars` file and supply valid values. Review the plan before applying.

## Implementation status

This is an extensible foundation and documentation scaffold. Resource modules should be implemented and tested against the selected AzureRM provider version before use. No cloud resources are created by publishing this repository.

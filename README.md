<div align="center">

<img src="https://capsule-render.vercel.app/api?type=rounded&height=150&color=0:071A2F,50:0078D4,100:00D2FF&text=AZURE%20TERRAFORM%20FOUNDATION&fontColor=FFFFFF&fontSize=32&animation=twinkling" width="100%" alt="Azure Terraform Foundation"/>

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![IaC](https://img.shields.io/badge/Infrastructure_as_Code-0F766E?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Learning_Lab-64748B?style=for-the-badge)

**Reusable Terraform patterns for Azure foundations.**

</div>

## 🎯 Project Overview

This repository is a practical Terraform foundation for Azure. The current runnable root configuration provisions an Azure Resource Group through a reusable module. It also documents patterns for extending the platform with networking, AKS, PostgreSQL Flexible Server, private DNS and monitoring.

> **Honest scope:** The Resource Group module is implemented. Networking, AKS, database and monitoring are documented extension areas, not yet provisioned by this root configuration. Review subscription permissions, quotas, region availability and costs before applying.

## 🏛️ Architecture

```mermaid
flowchart TD
  V[Environment variables and tags] --> ROOT[Terraform root module]
  ROOT --> RG[Resource Group module]
  RG --> AZ[Azure Resource Group]
  AZ -. future module extensions .-> NET[VNet and Subnet]
  NET -.-> AKS[AKS]
  NET -.-> DB[PostgreSQL Flexible Server]
  DB -.-> DNS[Private DNS]
  ROOT -. future extension .-> MON[Azure Monitor diagnostics]
```

## 📁 Repository Structure

```text
.
├── modules/
│   ├── resource-group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── networking/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── environments/
│   ├── dev/terraform.tfvars.example
│   ├── uat/terraform.tfvars.example
│   └── prod/terraform.tfvars.example
├── .gitignore
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
└── terraform.tfvars.example
```

## ⚡ Quick Start

Prerequisites: Terraform >= 1.5 and Azure CLI authenticated to the intended subscription.

```bash
az login
az account show
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

After reviewing the plan and confirming the target subscription, apply deliberately:

```bash
terraform apply
```

On PowerShell, use `Copy-Item terraform.tfvars.example terraform.tfvars` instead of `cp`.

## 🔐 Security & State Standards

- State files and `.terraform/` are excluded by `.gitignore`.
- Real `.tfvars` files are ignored; only the example file is tracked.
- For team use, configure an Azure Storage remote backend with restricted data-plane permissions and state protection.
- Prefer OIDC/workload identity federation for CI authentication.
- Use least-privilege RBAC, reviewed plans and protected environment approvals.

## 🧩 Extension Roadmap

| Area | Current state | Next implementation |
|---|---|---|
| Resource Group | Implemented | Add tests and naming rules |
| Networking | Design only | VNet, subnet and NSG modules |
| AKS | Design only | Cluster module with quota and identity checks |
| PostgreSQL | Design only | Flexible Server and private DNS module |
| Monitoring | Design only | Diagnostic settings and alert modules |

## 🧪 Validation

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

## 📌 Maintainer

[rahulsharma582](https://github.com/rahulsharma582) · Azure · Terraform · Cloud Infrastructure

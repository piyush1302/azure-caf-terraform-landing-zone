# Enterprise Azure CAF Terraform Landing Zone

Production-grade **Microsoft Cloud Adoption Framework (CAF)** Landing Zone engineered in modular **Terraform**, designed for **100+ workload enterprise migrations** with **Hub-and-Spoke zero-trust networking**, **Azure Policy (CIS / MCSB)** guardrails, **blob-locked remote state**, **Infracost FinOps checks**, and **nightly drift detection**.

## Architecture Overview

```mermaid
flowchart TD
    Entra["Microsoft Entra ID Tenant"] --> Root["Tenant Root Management Group"]
    Root --> Plat["Platform MG"]
    Root --> LZ["Landing Zones MG"]
    Plat --> Conn["Connectivity - Hub VNet & Azure Firewall"]
    Plat --> Mgmt["Management - Log Analytics & AMA DCR"]
    LZ --> Corp["Corp - Internal Workloads (Spoke VNets)"]
    LZ --> Online["Online - DMZ / WAF Ingress"]
```

## Key Engineering Capabilities

- **CAF Management Group Hierarchy:** Separates `Platform` (`Identity`, `Management`, `Connectivity`) from `Landing Zones` (`Corp`, `Online`) and `Sandbox / Decommissioned` to enforce least-privilege RBAC and blast-radius isolation.
- **Hub-and-Spoke Zero-Trust Networking:** Central Hub VNet hosting `GatewaySubnet` (ExpressRoute / S2S VPN), `AzureFirewallSubnet`, and central **Private DNS Zones**, enforcing `0.0.0.0/0` UDR inspection across all Spoke VNets.
- **Governance & Defense-in-Depth:** Automated assignment of **CIS Azure Benchmark / MCSB** policy initiatives, **Log Analytics Workspace** centralization, and **Data Collection Rules (DCR)** for FinOps log filtering.
- **DevSecOps & Drift Detection Pipeline:** Azure DevOps YAML pipeline running `terraform fmt`, `tflint`, `tfsec`/`Checkov`, `Infracost`, `terraform plan -detailed-exitcode` nightly drift detection, manual peer approval gate, and blob-locked remote state via Managed Identity.

## Repository Structure

```text
azure-caf-terraform-landing-zone/
├── CODEOWNERS
├── .checkov.yml
├── .tflint.hcl
├── environments/
│   └── prod/
│       ├── backend.tf
│       ├── main.tf
│       └── terraform.tfvars.example
├── modules/
│   ├── governance-security/
│   │   ├── main.tf
│   │   └── variables.tf
│   ├── hub-spoke-network/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   └── management-groups/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
└── pipelines/
    └── azure-pipelines-terraform.yml
```

## Quickstart

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init -backend-config="use_azuread_auth=true"
terraform validate
terraform plan -out=tfplan
```

# Azure DevOps PR, CI & CD Pipelines

![Azure Pipelines](https://img.shields.io/badge/Azure_Pipelines-PR%20%7C%20CI%20%7C%20CD-0078D4?style=for-the-badge&logo=azuredevops)
![Azure Key Vault](https://img.shields.io/badge/Secrets-Azure_Key_Vault-10B981?style=for-the-badge)
![Observability](https://img.shields.io/badge/Telemetry-App_Insights-8B5CF6?style=for-the-badge)

Reusable multi-stage **Azure Pipelines** YAML templates implementing end-to-end **PR -> CI -> CD** workflows with **Azure Artifacts**, **Azure Key Vault**, **Staging & Production** deployments (Azure App Services, Virtual Machines, Azure Power Platform), and **Azure Monitor / Application Insights** feedback loops.

## CI/CD Workflow

```mermaid
flowchart LR
    Dev["Developer"] --> Repo["Repositories"]
    Repo --> PR["Azure Pipelines (PR): Lint / Security Scan / Build / Unit Tests"]
    PR --> CI["Azure Pipelines (CI): Key Vault Secrets / Artifacts / Integration Tests"]
    CI --> CD["Azure Pipelines (CD): Staging / Acceptance Tests / Manual Gate / Production"]
    CD --> Staging["Staging (App Services / VMs / Power Platform)"]
    CD --> Prod["Production (App Services / VMs / Power Platform)"]
    Prod --> Monitor["Azure Monitor + App Insights + Log Analytics"]
    Monitor -->|Feedback Loop| Dev
```

## Repository Structure

```text
azure-devops-pr-ci-cd-pipelines/
├── pipelines/
│   └── azure-pipelines-main.yml
├── templates/stages/
│   ├── validate.yml
│   ├── security-scan.yml
│   ├── cost-estimation.yml
│   ├── apply.yml
│   └── drift-detection.yml
├── scripts/
│   └── deploy-staging-prod.ps1
├── .gitignore
└── LICENSE
```
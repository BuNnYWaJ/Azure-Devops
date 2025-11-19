# Synergech Azure DevOps Terraform Configuration

This repository provisions and configures **Azure DevOps projects, repositories, pipelines, environments, and related security groups** using Terraform.  
It enforces consistency across the organization and integrates **Azure AD** for access control.

---

## 📂 Repository Structure

### 1. **provider.tf**
- Defines **Terraform settings**, backend, and required providers.
- Configures providers for:
  - **AzureAD** → manage Azure Active Directory groups and service principals.
  - **Azure DevOps** → manage projects, repos, pipelines, and policies.
  - **Azure Resource Manager (azurerm)** → manage Azure resources.
- Backend (`azurerm`) stores Terraform state securely in Azure Storage using Azure AD authentication.

🔑 **Key Points:**
- Sensitive values (client IDs, secrets, PAT) are passed via variables, not hardcoded.  
- Certain provider versions (e.g., `!= 1.5.0, != 1.8.0`) are excluded due to known issues.  

---

### 2. **main.tf**
- Calls the central **project configuration module**:  
  [`terraform-azuredevops-project-configuration`](https://dev.azure.com/synergech/Terraform%20Enterprise%20Modules).
- Passes variables to configure:
  - Project metadata (name, description, features).
  - Teams, Azure AD groups, and Azure DevOps groups.
  - Global contributors/readers.
  - Service connections to AzureRM.
  - Repositories with branch policies.
  - Pipelines (YAML-based) and folders.
  - Environments and approvers.
  - Variable groups and artifact feeds.
  - Admin state storage for Terraform backend.

🔑 **Key Points:**
- Centralizes all project resources into a reusable module.  
- Ensures governance by applying policies consistently.  

---

### 3. **variables.tf**
- Declares all **input variables** with:
  - Types (string, bool, object, list, map).
  - Descriptions for clarity.
- Covers:
  - Organization/project configuration.
  - Teams and groups.
  - Repo policies and pipelines.
  - Environments, feeds, and variable groups.
  - Admin state storage settings.

🔑 **Key Points:**
- Acts as a contract between `.tf` files and `.tfvars`.  
- Enables IDE hover tips and validation.  

---

### 4. **terraform.auto.tfvars**
- Provides **default values** for variables defined in `variables.tf`.  
- Auto-loaded by Terraform (no `-var-file` needed).  
- Defines actual values for:
  - Organization service URL.
  - Project details (name, template, features).
  - Teams and groups mapping.
  - Global contributors/readers.
  - Repos, pipelines, and environments.
  - Variable groups and feeds.

🔑 **Key Points:**
- Keeps configuration DRY (single source of truth).  
- Do **not** store secrets here — use variable groups or secure methods.  

---

## 🖼️ Architecture Diagram

```mermaid
flowchart TD

    subgraph Terraform[Terraform Setup]
        A[provider.tf] -->|Defines Providers| P[(Providers)]
        B[main.tf] -->|Calls Module| M[Project Configuration Module]
        C[variables.tf] -->|Declares Inputs| M
        D[terraform.auto.tfvars] -->|Supplies Values| M
    end

    subgraph Providers
        P1[AzureAD Provider] -->|Manages| G[Azure AD Groups]
        P2[Azure DevOps Provider] -->|Manages| DevOps[Azure DevOps Resources]
        P3[AzureRM Provider] -->|Manages| Azure[Azure Resources]
        P -.-> P1
        P -.-> P2
        P -.-> P3
    end

    M --> DevOps
    M --> G
    M --> Azure

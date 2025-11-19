##############################################################################################
# Terraform Provider Configuration (provider.tf)
#
# This file defines:
# - Terraform version and required providers
# - Remote backend configuration for state management
# - Provider blocks for AzureAD, Azure DevOps, and Azure Resource Manager
#
# Usage:
# - Ensure the required provider versions are installed before running `terraform init`.
# - Variables for sensitive credentials (client_id, client_secret, PAT) are defined in variables.tf
#   and should NOT be hardcoded here.
##############################################################################################

# ============================================================================================
# Terraform Settings
# - Sets required Terraform version.
# - Defines remote backend (AzureRM) for state storage.
# - Declares required provider sources and versions.
# ============================================================================================
terraform {
  required_version = "~> 1.5"

  backend "azurerm" {
    # Store Terraform state in Azure Storage (backend).
    # Uses Azure AD authentication instead of access keys.
    use_azuread_auth = true
  }

  required_providers {
    azuredevops = {
      source  = "microsoft/azuredevops"
      version = "~> 1, != 1.5.0, != 1.8.0" # Excludes known breaking versions
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3"
    }
  }
}

# ============================================================================================
# Azure Active Directory Provider
# - Used for managing Azure AD objects (users, groups, service principals).
# - Credentials are passed from variables (never hardcode secrets).
# ============================================================================================
provider "azuread" {
  alias         = "synergech"
  tenant_id     = var.azuread_provider_tenant_id
  client_id     = var.azuread_provider_client_id
  client_secret = var.azuread_provider_client_secret
}

# ============================================================================================
# Azure DevOps Provider
# - Connects to Azure DevOps organization to manage projects, repos, pipelines, etc.
# - Requires organization URL and a Personal Access Token (PAT).
# ============================================================================================
provider "azuredevops" {
  org_service_url       = var.azuredevops_org_service_url
  personal_access_token = var.azuredevops_personal_access_token
}

# ============================================================================================
# Azure Resource Manager Provider
# - Manages Azure resources (subscriptions, resource groups, services).
# - skip_provider_registration = true prevents automatic provider registration.
# ============================================================================================
provider "azurerm" {
  skip_provider_registration = true
  features {}
}

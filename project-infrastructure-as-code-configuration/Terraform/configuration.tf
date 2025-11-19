##############################################################################################
# Terraform Main Module Invocation (main.tf)
#
# This file calls the `terraform-azuredevops-project-configuration` module to configure:
# - Azure DevOps project creation and settings
# - Teams, groups, and permissions
# - Service connections and state storage
# - Repositories, branch policies, and pipelines
# - Environments, variable groups, and feeds
#
# Usage:
# - Ensure that all input variables used here are defined in variables.tf and values provided
#   in terraform.auto.tfvars.
# - This module enforces consistent DevOps project setup across the organization.
##############################################################################################

module "project_configuration" {
  # ==========================================================================================
  # Module Source
  # - Pulled from Azure DevOps Git repository.
  # - The `ref=develop` ensures the module is pinned to the `develop` branch.
  # ==========================================================================================
  source = "git@ssh.dev.azure.com:v3/techworldwithBuNny/Terraform%20Enterprise%20Modules/terraform-azuredevops-project-configuration?ref=develop"

  # ==========================================================================================
  # Project Configuration
  # - Defines the project name, description, features, and permissions.
  # ==========================================================================================
  project = var.project

  # ==========================================================================================
  # Teams and Groups
  # - Teams: Defines DevOps teams within the project.
  # - Azure AD Groups: Maps Azure AD groups to DevOps.
  # - Azure DevOps Groups: Custom group definitions inside DevOps.
  # ==========================================================================================
  teams          = var.teams
  azuread_groups = var.azuread_groups
  azdo_groups    = var.azdo_groups

  # ==========================================================================================
  # Access Control
  # - Contributors and Readers at the global (project-wide) level.
  # ==========================================================================================
  global_contributors = var.global_contributors
  global_readers      = var.global_readers

  # ==========================================================================================
  # Service Connections
  # - Defines AzureRM service connections for pipelines to deploy Azure resources.
  # ==========================================================================================
  service_connections_azurerm = var.service_connections_azurerm

  # ==========================================================================================
  # Admin State Storage
  # - Remote state configuration for admin resources.
  # - Typically stores Terraform state files in Azure Storage.
  # ==========================================================================================
  admin_state = {
    resource_group_name  = var.admin_state_resource_group_name
    storage_account_name = var.admin_state_storage_account
    container_name       = var.admin_state_container_name
    state_key            = var.admin_state_state_key
  }

  # ==========================================================================================
  # Pipeline Configuration
  # - Defines folders and YAML-based pipelines.
  # ==========================================================================================
  pipeline_folders = var.pipeline_folders

  # ==========================================================================================
  # Repositories
  # - Project repositories and their branch policies.
  # ==========================================================================================
  repos = var.repos

  # ==========================================================================================
  # Environments
  # - Deployment environments and required approvers.
  # ==========================================================================================
  environments = var.environments

  # ==========================================================================================
  # Repository Policies
  # - Global branch protection rules (e.g., approvals on main/develop).
  # ==========================================================================================
  global_repo_policies = var.global_repo_policies

  # ==========================================================================================
  # Variable Groups
  # - Shared variables and secrets used by pipelines.
  # ==========================================================================================
  variable_groups = var.variable_groups

  # ==========================================================================================
  # Artifact Feeds
  # - Feeds for managing and sharing build artifacts and dependencies.
  # ==========================================================================================
  feeds = var.feeds
}

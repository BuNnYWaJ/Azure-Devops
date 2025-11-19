##############################################################################################
# Terraform Auto Variables File (terraform.auto.tfvars)
#
# This file provides default values for Terraform variables when running `terraform plan/apply`.
# It automatically loads without needing the `-var-file` flag.
#
# Usage:
# - Update this file with your Azure DevOps organization details, project configuration,
#   repository policies, pipelines, environments, and security groups.
# - Do NOT commit secrets or credentials here; use secure variable groups instead.
# - Each section below corresponds to a variable defined in variables.tf.
##############################################################################################

# ============================================================================================
# Azure DevOps Organization Service URL
# ============================================================================================

azuredevops_org_service_url = "https://dev.azure.com/synergech/"

# ============================================================================================
# Project Configuration
# Defines the Azure DevOps project with its name, description, work item template,
# enabled features, and permission model.
# ============================================================================================

project = {
  name        = "Terraform Enterprise Modules"
  description = <<EOT
The Terraform Enterprise Modules project is designed to store and manage shared Terraform modules that are used across multiple Infrastructure as Code (IaC) repositories in other projects. The purpose of this project is to centralize reusable Terraform code that teams can easily reference, ensuring consistency and reducing redundancy. By maintaining a common set of modules, teams can avoid duplicating effort and focus on developing unique project-specific configurations.

This project contains Terraform modules that abstract common infrastructure patterns, such as the provisioning of cloud resources, network configurations, security setups, and more. These modules are built in HashiCorp Configuration Language (HCL) and are designed for reuse across various environments, reducing the need for repetitive coding and ensuring that best practices are followed.
EOT

  work_item_template = "Agile"

  features_boards       = "enabled"
  features_repositories = "enabled"
  features_pipelines    = "enabled"
  features_testplans    = "disabled"
  features_artifacts    = "disabled"

  enable_project_admins = false
  enable_build_admins   = false
  enable_contributors   = false
  enable_readers        = false

  enable_access_package_creation = false
  enable_generic_access_packages = false

  set_git_permissions = false
}

# ============================================================================================
# Global Contributors
# A list of contributor groups that will be assigned across the project.
# ============================================================================================

global_contributors = [
  "contributors"
]

# ============================================================================================
# Teams
# Defines DevOps teams within the project.
# ============================================================================================

teams = {
}

# ============================================================================================
# Azure DevOps Groups
# Maps Azure DevOps groups to Azure AD groups (for RBAC and membership sync).
# ============================================================================================

azdo_groups = {
  contributors = {
    name        = "Contributors"
    description = "Members of this group can contribute to the project"
    azuread_group_member_keys = [
      "contributors"
    ]
  }
  Cross-Project_Build_Identities = {
    name        = "Cross-Project Build Identities"
    description = "Members of this group can contribute to the project"
    azuread_group_member_keys = [
      "Cross-Project_Build_Identities"
    ]
    external_ids = [
      "svc.N2YzYjIzZWMtZDIwYS00MDFhLTg1Y2QtYTA5Y2NkNjY4Mzg3OkJ1aWxkOjY2YTY3MTJkLWI1Y2EtNGUzMy1iMjZjLWYyYjgxMmMxMjQ5NQ",  # Terraform Enterprise Modules Build Service (synergech)
      "svc.N2YzYjIzZWMtZDIwYS00MDFhLTg1Y2QtYTA5Y2NkNjY4Mzg3OkJ1aWxkOjRhMGVhOWRkLTQ2NzAtNDk0YS1iMDc3LWM0YzFkNzY2ZDk1NQ",  # Azure Devops Build Service (synergech)
      "svc.N2YzYjIzZWMtZDIwYS00MDFhLTg1Y2QtYTA5Y2NkNjY4Mzg3OkJ1aWxkOjkwZTU4NTYzLTgxYjItNGY0NS1iMjJmLWJjMDhmNzQ0MGU3MA",  # Infrastructure As Code Build Service (synergech)
    ]
  }
  reader_contributors = {
    name        = "Reader Contributors"
    description = "Members with read access and some contribution rights"
    azuread_group_member_keys = [
      "reader-contributors"
    ]
  }
  approvers = {
    name        = "DevOps Administrators"
    description = "Members with administrative privileges on the DevOps project"
    azuread_group_member_keys = [
      "approvers"
    ]
  }
  prod_pipeline_approvers = {
    name        = "Prod Pipeline Approvers"
    description = "Members responsible for approving production pipelines"
    azuread_group_member_keys = [
      "prod-pipeline-approvers"
    ]
  }
  infra_genie_contributors = {
    name        = "Infra Genie Contributors"
    description = "Members responsible for Infra Genie development and contributions"
    azuread_group_member_keys = [
      "infra-genie-contributors"
    ]
  }
  infra_genie_prod_pipeline_approvers = {
    name        = "Infra Genie Prod Pipeline Approvers"
    description = "Members of this group can approve production pipelines for Infra Genie"
    azuread_group_member_keys = [
      "infra-genie-prod-pipeline-approvers"
    ]
  }
}


# ============================================================================================
# Azure AD Groups
# Defines Azure Active Directory groups that can be linked with DevOps groups.
# ============================================================================================

azuread_groups = {
  contributors = {
    name = "Contributors"
  }
  Cross-Project_Build_Identities = {
    name = "Cross-Project Build Identities"
  }
  reader-contributors = {
    name = "Reader Contributors"
  }
  approvers = {
    name = "Approvers"
  }
  prod-pipeline-approvers = {
    name = "Prod Pipeline Approvers"
  }
  infra-genie-contributors = {
    name = "Infra Genie Contributors"
  }
  infra-genie-prod-pipeline-approvers = {
    name = "Infra Genie Prod Pipeline Approvers"
  }
}


# ============================================================================================
# Global Repository Policies
# Defines branch protection rules for all repositories (e.g., main & develop).
# ============================================================================================

global_repo_policies = {
  main-branch-policy = {
    branch_names                 = ["main"]
    on_push_reset_approved_votes = true
    # branch_policy = {
    #   pipelines = {
    #     pull-request-checks = {
    #       filename_patterns = [
    #         "/terraform/*.tf",
    #         "/terraform/**/*.tfvars",
    #         "/terraform/*.tfvars",
    #         "/terraform/**/*.json"
    #       ]
    #     }
    #   }
    # }
  }
}

# ============================================================================================
# Repositories
# Repository-specific settings including pipelines and policies.
# ============================================================================================

repos = {
  "azdo-yaml-templates" = {
    branch_policy_pipelines = {
      azdo-yaml-templates = {}
    }
    description = "Repository to manage Synergech site infrastructure as code (Managed by Terraform)"
  }
  "terraform-azuredevops-project-configuration" = {
    branch_policy_pipelines = {
      "terraform-azuredevops-project-configuration" = {}
    }
    description = "Repository to manage Azure DevOps project configuration as code (Managed by Terraform)"
  }
  "terraform-azurerm-appservice" = {
    branch_policy_pipelines = {
      "terraform-azurerm-appservice" = {}
    }
    description = "Terraform module to provision Azure App Service resources (Managed by Terraform)"
  }
  "terraform-azurerm-appserviceplan" = {
    branch_policy_pipelines = {
      "terraform-azurerm-appserviceplan" = {}
    }
    description = "Terraform module to provision Azure App Service Plans (Managed by Terraform)"
  }
  "terraform-azurerm-frontdoor-premium-v2" = {
    branch_policy_pipelines = {
      "terraform-azurerm-frontdoor-premium-v2" = {}
    }
    description = "Terraform module to provision Azure Front Door Premium v2 (Managed by Terraform)"
  }
  "terraform-azurerm-frontdoor-premium-waf-v2" = {
    branch_policy_pipelines = {
      "terraform-azurerm-frontdoor-premium-waf-v2" = {}
    }
    description = "Terraform module to provision Azure Front Door Premium WAF v2 (Managed by Terraform)"
  }
  "terraform-azurerm-key-vault" = {
    branch_policy_pipelines = {
      "terraform-azurerm-key-vault" = {}
    }
    description = "Terraform module to provision Azure Key Vault (Managed by Terraform)"
  }
  "terraform-azurerm-log-analytics-workspace" = {
    branch_policy_pipelines = {
      "terraform-azurerm-log-analytics-workspace" = {}
    }
    description = "Terraform module to provision Azure Log Analytics Workspace (Managed by Terraform)"
  }
  "terraform-azurerm-resource-group" = {
    branch_policy_pipelines = {
      "terraform-azurerm-resource-group" = {}
    }
    description = "Terraform module to provision Azure Resource Groups (Managed by Terraform)"
  }
  "terraform-azurerm-storage-account" = {
    branch_policy_pipelines = {
      "terraform-azurerm-storage-account" = {}
    }
    description = "Terraform module to provision Azure Storage Accounts (Managed by Terraform)"
  }
  "terraform-azurerm-virtual-network" = {
    branch_policy_pipelines = {
      "terraform-azurerm-virtual-network" = {}
    }
    description = "Terraform module to provision Azure Virtual Networks (Managed by Terraform)"
  }
  "terraform-azurerm-data-factory" = {
    branch_policy_pipelines = {
      "terraform-azurerm-data-factory" = {}
    }
    description = "Terraform module to provision Azure Data Factory (Managed by Terraform)"
  }
  "terraform-azurerm-mssql-server" = {
    branch_policy_pipelines = {
      "terraform-azurerm-mssql-server" = {}
    }
    description = "Terraform module to provision Azure MSSQL Server (Managed by Terraform)"
  }
  "terraform-azurerm-sql-database" = {
    branch_policy_pipelines = {
      "terraform-azurerm-sql-database" = {}
    }
    description = "Terraform module to provision Azure SQL Server (Managed by Terraform)"
  }
  "terraform-azurerm-postgresql-flexible-server" = {
    branch_policy_pipelines = {
      "terraform-azurerm-postgresql-flexible-server" = {}
    }
    description = "Terraform module to provision postgresql flexible Server (Managed by Terraform)"
  }
  "terraform-azurerm-windows-virtual-machine" = {
    branch_policy_pipelines = {
      "terraform-azurerm-windows-virtual-machine" = {}
    }
    description = "Terraform module to provision Azure Windows Virtual Machine. (Managed by Terraform)"
  }
  "terraform-azurerm-linux-virtual-machine" = {
    branch_policy_pipelines = {
      "terraform-azurerm-linux-virtual-machine" = {}
    }
    description = "Terraform module to provision Azure Linux Virtual Machine.(Managed by Terraform)"
  }
  "terraform-azurerm-private-dns-zone" = {
    branch_policy_pipelines = {
      "terraform-azurerm-private-dns-zone" = {}
    }
    description = "Terraform module to provision Private DNS zones within Azure DNS.(Managed by Terraform)"
  }
}

# ============================================================================================
# Environments
# Defines deployment environments and their approvers.
# ============================================================================================

environments = {
}

# ============================================================================================
# Pipeline Folders
# Groups and defines pipelines with YAML definitions.
# ============================================================================================

pipeline_folders = {

}

# ============================================================================================
# Pipeline Folders
# Groups and defines pipelines with YAML definitions.
# ============================================================================================

feeds = {
}

# ============================================================================================
# Variable Groups
# Defines shared variable groups accessible by pipelines.
# ============================================================================================

variable_groups = {
  syn-devops-ssh-key = {
    name        = "syn-devops-ssh-key"
    description = "Environment variables for DevOps SSH key management in Synergech pipelines. (Managed by Terraform)"
  }
  syn-azdo-runners = {
    name        = "syn-azdo-runners"
    description = "Environment variables for managing Azure DevOps self-hosted runners in Synergech pipelines. (Managed by Terraform)"
  }
}

# ============================================================================================
# End of terraform.auto.tfvars  
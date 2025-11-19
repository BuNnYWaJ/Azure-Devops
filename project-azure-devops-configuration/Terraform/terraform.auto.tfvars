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
  name        = "Azure Devops"
  description = <<EOT
This project serves as the central repository for Infrastructure as Code (IaC) using Terraform. It manages all other projects and their associated repositories, pipelines, security groups, policies, and configurations within the Azure DevOps environment. The goal is to ensure standardized, scalable, and automated infrastructure provisioning across the organization.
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
  platform_team = {
    name        = "Platform Team"
    description = "Members of this group are responsible for managing and maintaining core platform infrastructure, CI/CD, and foundational services"
    azuread_group_member_keys = [
      "platform_team"
    ]
  }
  reader_contributors = {
    name        = "Reader Contributors"
    description = "Members with read access and some contribution rights"
    azuread_group_member_keys = [
      "reader-contributors"
    ]
  }
  prod_pipeline_approvers = {
    name        = "Prod Pipeline Approvers"
    description = "Members responsible for approving production pipelines"
    azuread_group_member_keys = [
      "prod-pipeline-approvers"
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
  platform_team = {
    name = "platform_team"
  }
  reader-contributors = {
    name = "Reader Contributors"
  }
  prod-pipeline-approvers = {
    name = "Prod Pipeline Approvers"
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
  "project-azure-devops-configuration" = {
    branch_policy_pipelines = {
      project-azure-devops-configuration = {}
    }
    description = "Azure DevOps project configuration repository, managed and maintained via Terraform."
  }

  "project-infrastructure-as-code-configuration" = {
    branch_policy_pipelines = {
      project-infrastructure-as-code-configuration = {}
    }
    description = "Infrastructure-as-Code project configuration repository, managed and maintained via Terraform."
  }

  "project-synergech-internal-tools-configuration" = {
    branch_policy_pipelines = {
      project-synergech-internal-tools-configuration = {}
    }
    description = "Synergech internal tools configuration project configuration repository, managed and maintained via Terraform."
  }

  "project-synergech-products-hub-configuration" = {
    branch_policy_pipelines = {
      project-synergech-products-hub-configuration = {}
    }
    description = "Synergech Products Hub project configuration repository, managed and maintained via Terraform."
  }

  "project-terraform-enterprise-modules-configuration" = {
    branch_policy_pipelines = {
      project-terraform-enterprise-modules-configuration = {}
    }
    description = "Terraform Enterprise modules configuration repository, managed and maintained via Terraform."
  }
  "project-Synergech-Co-Lab-configuration" = {
    branch_policy_pipelines = {
      project-Synergech-Co-Lab-configuration = {}
    }
    description = "Synergech Co-Lab project configuration repository, managed and maintained via Terraform."
  }
}


# ============================================================================================
# Environments
# Defines deployment environments and their approvers.
# ============================================================================================

environments = {
  project-azure-devops-configuration-prod = {
    approvers   = []
    description = "Environment for managing Azure devops Project deployment (Managed by Terraform)"
  }
  project-terraform-enterprise-modules-configuration-prod = {
    approvers   = []
    description = "Environment for managing Terraform Enterprise Modules Project deployment (Managed by Terraform)"
  }
  project-infrastructure-as-code-configuration-prod = {
    approvers   = []
    description = "Environment for managing infrastructure As code Project deployment (Managed by Terraform)"
  }
  project-synergech-products-hub-configuration-prod = {
    approvers   = []
    description = "Environment for managing Synergech products hub Project deployment (Managed by Terraform)"
  }
  project-synergech-internal-tools-configuration-prod = {
    approvers   = []
    description = "Environment for managing Synergech internal tools configuration Project deployment (Managed by Terraform)"
  }
  project-Synergech-Co-Lab-configuration-prod = {
    approvers   = []
    description = "Environment for managing Synergech Co-Lab project configuration Project deployment (Managed by Terraform)"
  }
}

# ============================================================================================
# Pipeline Folders
# Groups and defines pipelines with YAML definitions.
# ============================================================================================



pipeline_folders = {
  project-azure-devops-configuration = {
    pipelines = {
      "project-azure-devops-configuration" = {
        yaml_file_repo_name = "project-azure-devops-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }
  project-infrastructure-as-code-configuration = {
    pipelines = {
      "project-infrastructure-as-code-configuration" = {
        yaml_file_repo_name = "project-infrastructure-as-code-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }
  project-synergech-internal-tools-configuration = {
    pipelines = {
      "project-synergech-internal-tools-configuration" = {
        yaml_file_repo_name = "project-synergech-internal-tools-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }
  project-synergech-products-hub-configuration = {
    pipelines = {
      "project-synergech-products-hub-configuration" = {
        yaml_file_repo_name = "project-synergech-products-hub-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }
  project-terraform-enterprise-modules-configuration = {
    pipelines = {
      "project-terraform-enterprise-modules-configuration" = {
        yaml_file_repo_name = "project-terraform-enterprise-modules-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }

  project-Synergech-Co-Lab-configuration = {
    pipelines = {
      "project-Synergech-Co-Lab-configuration" = {
        yaml_file_repo_name = "project-Synergech-Co-Lab-configuration"
        yaml_file_path      = ".azuredevops/azdo-pipeline.yml"
      }
    }
  }
}

# ============================================================================================
# Feeds 
# Groups and defines pipelines with YAML definitions.
# ============================================================================================

feeds = {
}

# ============================================================================================
# Variable Groups
# Defines shared variable groups accessible by pipelines.
# ============================================================================================

variable_groups = {
  azdo = {
    name        = "azdo"
    description = "Environment variables for azdo. (Managed by Terraform)"
  }
  azure_sp = {
    name        = "azure_sp"
    description = "Environment variables for azure_sp. (Managed by Terraform)"
  }
  sp-lib = {
    name        = "sp-lib"
    description = "Environment variables for sp-lib. (Managed by Terraform)"
  }
  syn-devops-ssh-key = {
    name        = "syn-devops-ssh-key"
    description = "Environment variables for DevOps SSH key management in Synergech pipelines. (Managed by Terraform)"
  }
  syn-azdo-runners = {
    name        = "syn-azdo-runners"
    description = "Environment variables for managing Azure DevOps self-hosted runners in Synergech pipelines. (Managed by Terraform)"
  }
  project-azure-devops-configuration_backend_azure_rm = {
    name        = "project-azure-devops-configuration_backend_azure_rm"
    description = "Backend configuration for azure devops. (Managed by Terraform)"
  }
  project-terraform-enterprise-modules-configuration_backend_azure_rm = {
    name        = "project-terraform-enterprise-modules-configuration_backend_azure_rm"
    description = "Backend configuration for Terraform Enterprise Modules. (Managed by Terraform)"
  }
  project-infrastructure-as-code-configuration_backend_azure_rm = {
    name        = "project-infrastructure-as-code-configuration_backend_azure_rm"
    description = "Backend configuration for Infrastructure As Code. (Managed by Terraform)"
  }
  project-synergech-internal-tools-configuration_backend_azure_rm = {
    name        = "project-synergech-internal-tools-configuration_backend_azure_rm"
    description = "Backend configuration for synergech internal tools. (Managed by Terraform)"
  }
  project-synergech-products-hub-configuration_backend_azure_rm = {
    name        = "project-synergech-products-hub-configuration_backend_azure_rm"
    description = "Backend configuration for synergech products hub. (Managed by Terraform)"
  }

  project-Synergech-Co-Lab-configuration_backend_azure_rm = {
    name        = "project-Synergech-Co-Lab-configuration_backend_azure_rm"
    description = "Backend configuration for synergech Co-Lab. (Managed by Terraform)"
  }
}

# ============================================================================================
# End of terraform.auto.tfvars  
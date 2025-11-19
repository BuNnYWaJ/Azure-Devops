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
  name               = "Infrastructure As Code"
  description        = "Centralized repository and framework for managing Synergech's infrastructure using Infrastructure as Code (IaC) practices. This project enables automated, consistent, and scalable provisioning of cloud and DevOps resources under a unified governance model."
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
  internal_tools_contributors = {
    name        = "internal-tools Contributors"
    description = "Members responsible for internal-tools development and contributions"
    azuread_group_member_keys = [
      "internal-tools-contributors"
    ]
  }
  internal_tools_prod_pipeline_approvers = {
    name        = "internal-tools Prod Pipeline Approvers"
    description = "Members of this group can approve production pipelines for internal-tools"
    azuread_group_member_keys = [
      "internal-tools-prod-pipeline-approvers"
    ]
  }
  atg_contributors = {
    name        = "ATG Contributors"
    description = "Members responsible for ATG development and contributions"
    azuread_group_member_keys = [
      "atg-contributors"
    ]
  }
  atg_prod_pipeline_approvers = {
    name        = "ATG Prod Pipeline Approvers"
    description = "Members of this group can approve production pipelines for ATG"
    azuread_group_member_keys = [
      "atg-prod-pipeline-approvers"
    ]
  }
  qp_genie_contributor = {
    name        = "qp-genie contributor"
    description = "Members responsible for qp-genie development and contributions"
    azuread_group_member_keys = [
      "qp-genie-contributor"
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
  internal-tools-contributors = {
    name = "internal-tools Contributors"
  }
  internal-tools-prod-pipeline-approvers = {
    name = "internal-tools Prod Pipeline Approvers"
  }
  atg-contributors = {
    name = "ATG Contributors"
  }
  atg-prod-pipeline-approvers = {
    name = "ATG Prod Pipeline Approvers"
  }
  qp-genie-contributor = {
    name = "qp-genie contributor"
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
  "syn-self-hosted-agent-infra" = {
    branch_policy_pipelines = {
      syn-self-hosted-agent-infra = {}
    }
    description = "Managing self-hosted agent infrastructure in Azure, including virtual machines, networking configurations, monitoring, and access controls. (Managed by Terraform)"
  }
  "syn-centralized-law-infra" = {
    branch_policy_pipelines = {
      syn-centralized-law-infra = {}
    }
    description = "Centralized Log Analytics Workspace for synergech monitoring and automation (Managed by Terraform)"
  }
  "syn-centralized-network-infra" = {
    branch_policy_pipelines = {
      syn-centralized-network-infra = {}
    }
    description = "Managing centralized network infrastructure in Azure, including virtual networks (VNETs), subnets, network security groups (NSGs), route tables, private endpoints, and VNET peering. (Managed by Terraform)"
  }
  "syn-centralized-private-DNS-infra" = {
    branch_policy_pipelines = {
      syn-centralized-private-DNS-infra = {}
    }
    description = "Managing centralized Azure DNS Private Resolver. (Managed by Terraform)"
  }
  "syn-site-infra" = {
    branch_policy_pipelines = {
      syn-site-infra = {}
    }
    description = "Repository to manage Synergech site infrastructure as code (Managed by Terraform)"
  }
  "syn-intune-infra" = {
    branch_policy_pipelines = {
      syn-intune-infra = {}
    }
    description = "Repository for managing Infra Genie infrastructure-as-code and automation pipelines. (Managed by Terraform)"
  }
  "syn-infragenie-infra" = {
    branch_policy_pipelines = {
      syn-infragenie-infra = {}
    }
    description = "Repository for Infra Genie infrastructure code and automation scripts (Managed by Terraform)"
  }
  "syn-internal-tools-infra" = {
    branch_policy_pipelines = {
      syn-infragenie-infra = {}
    }
    description = "Repository for internal-tools infrastructure code and automation scripts (Managed by Terraform)"
  }
  "afc-app-infra" = {
    branch_policy_pipelines = {
      afc-app-infra = {}
    }
    description = "Repository for AFC infrastructure code and automation scripts (Managed by Terraform)"
  }
  "atg-app-infra" = {
    branch_policy_pipelines = {
      atg-app-infra = {}
    }
    description = "Repository for ATG infrastructure code and automation scripts (Managed by Terraform)"
  }
  "qp-genie-infra" = {
    branch_policy_pipelines = {
      qp-genie-infra = {}
    }
    description = "Repository for QP-Genie infrastructure code and automation scripts (Managed by Terraform)"
  }
}

# ============================================================================================
# Environments
# Defines deployment environments and their approvers.
# ============================================================================================

environments = {
  syn-self-hosted-agent-infra-prod = {
    approvers   = []
    description = "Environment for Self-hosted agent infrastructure in Azure infrastructure deployment (Managed by Terraform)"
  }
  syn-centralized-law-infra-prod = {
    approvers   = []
    description = "Environment for Centralized Log Analytics Workspace infrastructure deployment (Managed by Terraform)"
  }
  syn-centralized-network-infra-prod = {
    approvers   = []
    description = "Environment for Centralized network infrastructure in Azure infrastructure deployment (Managed by Terraform)"
  }
  syn-centralized-private-DNS-infra-prod = {
    approvers   = []
    description = "Managing centralized Azure DNS Private Resolver. (Managed by Terraform)"
  }
  syn-site-infra-prod = {
    approvers             = []
    description           = "Environment for managing Synergech site infrastructure deployments (Managed by Terraform)"
    requester_can_approve = true
  }
  syn-intune-infra-prod = {
    approvers   = []
    description = "Environment for managing Synergech Intune infrastructure deployment (Managed by Terraform)"
  }
  syn-infragenie-infra-prod = {
    approvers   = []
    description = "Environment for Infra Genie infrastructure deployment (Managed by Terraform)"
  }
  syn-internal-tools-infra-prod = {
    approvers   = []
    description = "Environment for Internal tools infrastructure deployment (Managed by Terraform)"
  }
  syn-internal-tools-infra-dev = {
    approvers   = []
    description = "Environment for Internal tools infrastructure deployment (Managed by Terraform)"
  }
  afc-app-infra-prod = {
    approvers   = []
    description = "Environment for AFC infrastructure deployment (Managed by Terraform)"
  }
  atg-app-infra-prod = {
    approvers   = []
    description = "Environment for ATG infrastructure deployment (Managed by Terraform)"
  }
  qp-genie-infra-prod = {
    approvers   = []
    description = "Environment for QP-Genie infrastructure deployment (Managed by Terraform)"
  }
}

# ============================================================================================
# Pipeline Folders
# Groups and defines pipelines with YAML definitions.
# ============================================================================================

pipeline_folders = {
  syn-self-hosted-agent-infra = {
    pipelines = {
      "syn-self-hosted-agent-infra-prod" = {
        yaml_file_repo_name = "syn-self-hosted-agent-infra"
        yaml_file_path      = "/azure-pipelines.yml"
        //allowed_environments        = [""]
        //allowed_service_connections = [""]
        //allowed_variable_groups     = ["syn-self-hosted-agent-infra-variable-groups"]
        //build_variables = {
        //  APP_NAME_DEV = {
        //    name  = "APP_NAME_DEV"
        //    value = "syn-self-hosted-agent-infra"
        //  }
        //}
      }
    }
  }

  syn-centralized-law-infra = {
    pipelines = {
      "syn-centralized-law-infra-dev" = {
        yaml_file_repo_name = "syn-centralized-law-infra"
        yaml_file_path      = "/syn-centralized-law-infra-dev.yml"
      }
      "syn-centralized-law-infra-test" = {
        yaml_file_repo_name = "syn-centralized-law-infra"
        yaml_file_path      = "/syn-centralized-law-infra-test.yml"
      }
      "syn-centralized-law-infra-prod" = {
        yaml_file_repo_name = "syn-centralized-law-infra"
        yaml_file_path      = "/syn-centralized-law-infra-prod.yml"
      }
    }
  }

  syn-centralized-network-infra = {
    pipelines = {
      "syn-centralized-network-infra-dev" = {
        yaml_file_repo_name = "syn-centralized-network-infra"
        yaml_file_path      = "/syn-centralized-network-infra-dev-pipelines.yml"
      }
      "syn-centralized-network-infra-test" = {
        yaml_file_repo_name = "syn-centralized-network-infra"
        yaml_file_path      = "/syn-centralized-network-infra-test-pipelines.yml"
      }
      "syn-centralized-network-infra-prod" = {
        yaml_file_repo_name = "syn-centralized-network-infra"
        yaml_file_path      = "/syn-centralized-network-infra-prod-pipelines.yml"
      }
    }
  }

  syn-centralized-private-DNS-infra = {
    pipelines = {
      "syn-centralized-private-DNS-infra-prod" = {
        yaml_file_repo_name = "syn-centralized-private-DNS-infra"
        yaml_file_path      = "/azure-pipelines.yml"
      }
    }
  }
  
  syn-site-infra = {
    pipelines = {
      "syn-site-infra-prod" = {
        yaml_file_repo_name = "syn-site-infra"
        yaml_file_path      = "/azure-pipelines.yml"
      }
    }
  }

  syn-intune-infra = {
    pipelines = {
      "syn-intune-infra-prod" = {
        yaml_file_repo_name = "syn-intune-infra"
        yaml_file_path      = "/azure-pipelines.yml"
      }
    }
  }

  syn-infragenie-infra = {
    pipelines = {
      "syn-infragenie-infra-dev" = {
        yaml_file_repo_name = "syn-infragenie-infra"
        yaml_file_path      = "/syn-infragenie-infra-dev-pipelines.yml"
      }
      "syn-infragenie-infra-test" = {
        yaml_file_repo_name = "syn-infragenie-infra"
        yaml_file_path      = "/syn-infragenie-infra-test-pipelines.yml"
      }
      "syn-infragenie-infra-prod" = {
        yaml_file_repo_name = "syn-infragenie-infra"
        yaml_file_path      = "/syn-infragenie-infra-prod-pipelines.yml"
      }
    }
  }

  syn-internal-tools-infra = {
    pipelines = {
      "syn-internal-tools-infra-dev" = {
        yaml_file_repo_name = "syn-internal-tools-infra"
        yaml_file_path      = "/syn-internal-tools-infra-dev-pipelines.yml"
      }
      "syn-internal-tools-infra-test" = {
        yaml_file_repo_name = "syn-internal-tools-infra"
        yaml_file_path      = "/syn-internal-tools-infra-test-pipelines.yml"
      }
      "syn-internal-tools-infra-prod" = {
        yaml_file_repo_name = "syn-internal-tools-infra"
        yaml_file_path      = "/syn-internal-tools-infra-prod-pipelines.yml"
      }
    }
  }
  afc-app-infra = {
    pipelines = {
      "afc-app-infra-prod" = {
        yaml_file_repo_name = "afc-app-infra"
        yaml_file_path      = "/afc-app-dev-ue2-pipeline.yml"
      }
    }
  }
  atg-app-infra = {
    pipelines = {
      "atg-app-infra-dev" = {
        yaml_file_repo_name = "atg-app-infra"
        yaml_file_path      = "/atg-app-dev-ue2-pipeline.yml"
      }
    }
  }

  qp-genie-infra = {
    pipelines = {
      "qp-genie-infra-dev" = {
        yaml_file_repo_name = "qp-genie-infra"
        yaml_file_path      = "/qp-genie-infra-dev-pipelines.yml"
      }
    }
  }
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
  syn-self-hosted-agent = {
    name        = "syn-self-hosted-agent"
    description = "Environment variables for managing Azure self-hosted agents in Synergech pipelines. (Managed by Terraform)"
  }

  syn-centralized-law-infra = {
    name        = "syn-centralized-law-infra-prod"
    description = "Environment variables for DevOps SSH key management in Synergech pipelines. (Managed by Terraform)"
  }
  syn-centralized-network-infra = {
    name        = "syn-centralized-network-infra-prod"
    description = "Environment variables for DevOps SSH key management in Synergech pipelines. (Managed by Terraform)"
  }
  syn-centralized-private-DNS-infra = {
    name        = "syn-centralized-private-DNS-infra-prod"
    description = "Managing centralized Azure DNS Private Resolver. (Managed by Terraform)"
  }
  syn-site-infra = {
    name        = "syn-site-infra-prod"
    description = "Environment variables for the Synergech site pipeline to access the Synergech AzDO instance. (Managed by Terraform)"
  }
  syn-intune-infra = {
    name        = "syn-intune-infra-prod"
    description = "Environment variables for the Synergech intune pipeline to access the Synergech AzDO instance. (Managed by Terraform)"
  }
  syn-infragenie-infra = {
    name        = "syn-infragenie-infra-prod"
    description = "Environment variables for the Infra Genie pipeline to access the Infra Genie AzDO instance. (Managed by Terraform)"
  }
  syn-internal-tools-infra = {
    name        = "syn-internal-tools-infra-prod"
    description = "Environment variables for the internal-tools pipeline to access the internal-tools AzDO instance. (Managed by Terraform)"
  }
  afc-app-infra = {
    name        = "afc-app-infra-prod"
    description = "Environment variables for the AFC Infra pipeline to access the Infra Genie AzDO instance. (Managed by Terraform)"
  }
  atg-app-infra = {
    name        = "atg-app-infra-prod"
    description = "Environment variables for the ATG Infra pipeline to access the Infra Genie AzDO instance. (Managed by Terraform)"
  }
  qp-genie-infra = {
    name        = "qp-genie-infra-prod"
    description = "Environment variables for the QP-Genie Infra pipeline to access the Infra Genie AzDO instance. (Managed by Terraform)"
  }
}

# ============================================================================================
# End of terraform.auto.tfvars  
variable "azuredevops_personal_access_token" {
  description = "Personal Access Token for Azure DevOps."
  type        = string
}

variable "azuredevops_org_service_url" {
  description = "URL of the parent Azure DevOps organization."
  type        = string
}

variable "azuread_provider_tenant_id" {
  description = "Tenant id of the Azure AD tenant connected to the parent Azure DevOps organization."
  type        = string
}

variable "azuread_provider_client_id" {
  description = "Client id of the service principal that can connect to the Azure AD tenant that is connected to the parent Azure DevOps organization."
  type        = string
}

variable "azuread_provider_client_secret" {
  description = "Client secret of the service principal that can connect to the Azure AD tenant that is connected to the parent Azure DevOps organization."
  type        = string
}

variable "project" {
  description = "Basic configuration for the Azure DevOps project"
  type = object({
    name                               = string
    description                        = optional(string, "Managed by Terraform")
    work_item_template                 = string
    features_boards                    = string
    features_repositories              = string
    features_pipelines                 = string
    features_testplans                 = string
    features_artifacts                 = string
    enable_project_admins              = optional(bool, false)
    enable_build_admins                = optional(bool, false)
    enable_contributors                = optional(bool, false)
    enable_readers                     = optional(bool, false)
    enable_access_package_creation     = bool
    enable_generic_access_packages     = bool
    set_git_permissions                = bool
    custom_contributor_git_permissions = optional(map(string))
  })
}

variable "teams" {
  description = "Azure DevOps teams to create and use as resources in `var.access_packages` and as members in `var.azdo_groups`"
  type = map(object({
    name               = string
    description        = optional(string, "Managed by Terraform")
    shared_query_paths = optional(list(string), ["/"])
    area_paths         = optional(list(string), ["/"])
  }))
  default = {}
}

variable "azuread_groups" {
  description = "Azure AD groups to create and use as resources in `var.access_packages` and as members in `var.azdo_groups`"
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")
  }))
  default = {}
}


variable "azdo_groups" {
  description = "Azure DevOps groups to create for segmenting access to things like approving pull requests, environment approval checks, and repo contributors"
  type = map(object({
    name                      = string
    description               = optional(string, "Managed by Terraform")
    azuread_group_member_keys = optional(list(string), [])
    azuredevops_team_members = optional(list(object({
      team_key    = string
      only_admins = optional(bool, false)
    })), [])
    external_ids             = optional(list(string), [])
    permissions              = optional(map(string), {})
    area_permissions         = optional(map(string), {})
    git_permissions          = optional(map(string), {})
    build_folder_permissions = optional(map(string), {})
  }))
  default = {}
}

variable "global_contributors" {
  description = "Keys from `var.azdo_groups` for groups which will inherit the default permissions for generic Contributors across all repos and build folders"
  type        = list(string)
  default     = []
}

variable "global_readers" {
  description = "Keys from `var.azdo_groups` for groups which will inherit the default permissions for generic Readers across all repos and build folders"
  type        = list(string)
  default     = []
}

variable "service_connections_azurerm" {
  description = "Service connections that enable access to an Azure subscription or resource group"
  type = map(object({
    description           = optional(string, "Managed by Terraform")
    tenant_id             = string
    subscription_id       = string
    subscription_name     = string
    service_principal_id  = string
    service_principal_key = string

    admins  = optional(list(string), [])
    readers = optional(list(string), [])
  }))
  default = {}
}
#################################################
# Remote State
#################################################
variable "admin_state_resource_group_name" {
  type = string
}
variable "admin_state_storage_account" {
  type = string
}
variable "admin_state_container_name" {
  type = string
}
variable "admin_state_state_key" {
  type = string
}
#################################################

variable "pipeline_folders" {
  type = map(object({
    contributors = optional(list(string), [])
    readers      = optional(list(string), [])
    pipelines = optional(map(object({
      yaml_file_repo_name                     = string
      yaml_file_path                          = string
      branch_name                             = optional(string, "refs/heads/main")
      allowed_service_connections             = optional(list(string), [])
      allowed_service_connections_sonar       = optional(list(string), [])
      allowed_service_connections_artifactory = optional(list(string), [])
      allowed_environments                    = optional(list(string), [])
      allowed_variable_groups                 = optional(list(string), [])
      build_variables                         = optional(map(string), {})
      // build_variables = optional(map(object({
      //   name           = string
      //   value          = string
      //   allow_override = optional(bool, false)
      // })))
    })), {})
  }))
  default = {}
}
variable "repos" {
  type = map(object({
    init_type           = optional(string, "Clean")
    init_source_url     = optional(string, "https://dev.azure.com/synergech")
    enabled             = optional(bool, true)
    service_connection  = optional(string, "")
    contributors        = optional(list(string), [])
    readers             = optional(list(string), [])
    additional_branches = optional(list(string), [])
    default_branch      = optional(string, "main")

    include_default_branch_lock_policy = optional(bool, false)

    branch_policy = optional(object({
      locks = optional(map(object({
        enabled  = optional(bool, true)
        blocking = optional(bool, true)
        settings = object({
          name = string
          scope = map(object({
            branch_name = optional(string, "main")
          }))
        })
      })), {})
      merge_types = optional(map(object({
        enabled  = optional(bool, true)
        blocking = optional(bool, true)

        allow_squash                  = optional(bool, true)
        allow_rebase_and_fast_forward = optional(bool, true)
        allow_basic_no_fast_forward   = optional(bool, true)
        allow_rebase_with_merge       = optional(bool, true)
        branch_names                  = optional(list(string), [])
        prefixes                      = optional(list(string), [])

      })), {})
      pipelines = optional(map(object({
        enabled           = optional(bool, true)
        filename_patterns = optional(list(string), [])
        branch_names      = optional(list(string), []) # default branch if nothing is specified and prefix is empty
        prefixes          = optional(list(string), [])
      })), {})
      auto_reviewers = optional(map(object({
        enabled         = optional(bool, true)
        blocking        = optional(bool, true)
        reviewer_count  = optional(number, 1)
        reviewer_groups = list(string)
        message         = string
        path_filters    = optional(list(string), [])
        branch_names    = optional(list(string), [])
        prefixes        = optional(list(string), [])
      })), {})
      linked_work_items = optional(map(object({
        enabled      = optional(bool, true)
        blocking     = optional(bool, true)
        branch_names = optional(list(string), [])
        prefixes     = optional(list(string), [])
      })), {})
      comments = optional(map(object({
        enabled      = bool
        blocking     = optional(bool, true)
        branch_names = optional(list(string), [])
        prefixes     = optional(list(string), [])
      })), {})
      peer_reviews = optional(map(object({
        enabled                      = optional(bool, true)
        blocking                     = optional(bool, true)
        on_push_reset_approved_votes = optional(bool, true)
        reviewer_count               = optional(number, 1)
        branch_names                 = optional(list(string), [])
        prefixes                     = optional(list(string), [])
      })), {})
    }), {})
  }))
  default = {}
}


variable "environments" {
  type = map(object({
    description           = optional(string, "Managed by Terraform")
    approvers             = optional(list(string), [])
    approval_timeout      = optional(number, 7200)
    requester_can_approve = optional(bool, false)
  }))
  description = "Our environments match our subscription names."
  default     = {}
}
# variable "global_repo_policies" {
#   type = map(object({
#     branch_name = string
#     branch_policy_pipelines = optional(map(object({
#       enabled           = optional(bool, true)
#       filename_patterns = optional(list(string), [])
#     })), {})
#     auto_reviewers = optional(map(object({
#       reviewer_groups = list(string)
#       message         = string
#       path_filters    = optional(list(string), [])
#     })), {})
#   }))
#   description = "Policies that are set on all repos"
#   default     = {}
# }
variable "global_repo_policies" {
  description = "Policies that are set on all repos"

  type = map(object({
    branch_names = optional(list(string), [])
    prefixes     = optional(list(string), [])
    enabled      = optional(bool, true)
    blocking     = optional(bool, true)

    branch_policy = optional(object({
      pipelines = optional(map(object({
        enabled           = optional(bool, true)
        filename_patterns = optional(list(string), [])
      })), {})

      auto_reviewers = optional(map(object({
        reviewer_groups = list(string)
        enabled         = optional(bool, true)
        blocking        = optional(bool, true)
        reviewer_count  = optional(number, 1)
        message         = string
        path_filters    = optional(list(string), [])
      })), {})
    }), {})
  }))

  default = {}
}


variable "variable_groups" {
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")

    administrators = optional(list(string), [])
    readers        = optional(list(string), [])
  }))
  default = {}
}

variable "feeds" {
  type = map(object({
    name              = string
    readers_keys      = optional(list(string), [])
    contributors_keys = optional(list(string), [])
    admins_keys       = optional(list(string), [])
  }))
  description = "Feeds to create within the project"
  default     = {}
}
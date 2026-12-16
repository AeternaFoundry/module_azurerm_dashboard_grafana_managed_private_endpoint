variable "dashboard_grafana_managed_private_endpoints" {
  description = <<EOT
Map of dashboard_grafana_managed_private_endpoints, attributes below
Required:
    - grafana_id
    - location
    - name
    - private_link_resource_id
Optional:
    - group_ids
    - private_link_resource_region
    - private_link_service_url
    - request_message
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    grafana_id                   = string
    location                     = string
    name                         = string
    private_link_resource_id     = string
    group_ids                    = optional(list(string))
    private_link_resource_region = optional(string)
    private_link_service_url     = optional(string)
    request_message              = optional(string)
    tags                         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        can(regex("\\A([a-zA-Z]{1}[a-zA-Z0-9\\-]{1,19}[a-zA-Z0-9]{1})\\z", v.name))
      )
    ])
    error_message = "Name length can only consist of alphanumeric characters or dashes, and must be between 2 and 20 characters long. It must begin with a letter and end with a letter or digit."
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.grafana_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.private_link_resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        v.private_link_resource_region == null || (length(v.private_link_resource_region) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        v.request_message == null || (length(v.request_message) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dashboard_grafana_managed_private_endpoints : (
        v.private_link_service_url == null || (can(regex("^([0-9A-Za-z\\-]+\\.){2,}([0-9A-Za-z\\-]+)\\.?$", v.private_link_service_url)))
      )
    ])
    error_message = "The URL must contain at least 3 parts separated by dots, containing only alphanumeric characters and hyphens"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


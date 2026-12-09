variable "api_management_api_releases" {
  description = <<EOT
Map of api_management_api_releases, attributes below
Required:
    - api_id
    - name
Optional:
    - notes
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_id = string
    name   = string
    notes  = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_api_releases : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_api_releases : (
        v.notes == null || (length(v.notes) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


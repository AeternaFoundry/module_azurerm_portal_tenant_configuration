variable "portal_tenant_configurations" {
  description = <<EOT
Map of portal_tenant_configurations, attributes below
Required:
    - private_markdown_storage_enforced
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    private_markdown_storage_enforced = bool
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}


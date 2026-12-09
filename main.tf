resource "azurerm_portal_tenant_configuration" "portal_tenant_configurations" {
  for_each = var.portal_tenant_configurations

  private_markdown_storage_enforced = each.value.private_markdown_storage_enforced

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}


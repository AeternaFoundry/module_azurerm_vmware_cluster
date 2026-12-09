resource "azurerm_vmware_cluster" "vmware_clusters" {
  for_each = var.vmware_clusters

  cluster_node_count = each.value.cluster_node_count
  name               = each.value.name
  sku_name           = each.value.sku_name
  vmware_cloud_id    = each.value.vmware_cloud_id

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


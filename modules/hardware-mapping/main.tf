resource "proxmox_hardware_mapping_pci" "this" {
  for_each = var.pci_mappings

  name             = each.key
  comment          = each.value.comment
  mediated_devices = each.value.mediated_devices
  map              = each.value.map
}

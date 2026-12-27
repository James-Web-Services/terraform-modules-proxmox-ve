output "pci_mapping_ids" {
  description = "Map of PCI hardware mapping names to their IDs."
  value       = { for name, mapping in proxmox_hardware_mapping_pci.this : name => mapping.id }
}

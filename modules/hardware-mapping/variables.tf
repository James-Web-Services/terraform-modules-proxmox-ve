variable "pci_mappings" {
  description = "Map of PCI hardware mappings, keyed by mapping name."

  type = map(object({
    comment          = optional(string)
    mediated_devices = optional(bool)

    map = set(object({
      id           = string
      node         = string
      path         = string
      comment      = optional(string)
      iommu_group  = optional(number)
      subsystem_id = optional(string)
    }))
  }))

  default = {}
}

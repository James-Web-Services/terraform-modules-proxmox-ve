<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_proxmox"></a> [proxmox](#requirement\_proxmox) | 0.127.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_proxmox"></a> [proxmox](#provider\_proxmox) | 0.127.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [proxmox_hardware_mapping_pci.this](https://registry.terraform.io/providers/bpg/proxmox/0.127.0/docs/resources/hardware_mapping_pci) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_pci_mappings"></a> [pci\_mappings](#input\_pci\_mappings) | Map of PCI hardware mappings, keyed by mapping name. | <pre>map(object({<br/>    comment          = optional(string)<br/>    mediated_devices = optional(bool)<br/><br/>    map = set(object({<br/>      id           = string<br/>      node         = string<br/>      path         = string<br/>      comment      = optional(string)<br/>      iommu_group  = optional(number)<br/>      subsystem_id = optional(string)<br/>    }))<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_pci_mapping_ids"></a> [pci\_mapping\_ids](#output\_pci\_mapping\_ids) | Map of PCI hardware mapping names to their IDs. |
<!-- END_TF_DOCS -->

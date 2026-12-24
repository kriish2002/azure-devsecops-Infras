variable "vnets" {
  description = "Virtual networks keyed by logical name."
  type = map(object({
    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))

  validation {
    condition = alltrue([
      for vnet in values(var.vnets) :
      length(trimspace(vnet.vnet_name)) > 0 &&
      length(trimspace(vnet.resource_group_name)) > 0 &&
      length(trimspace(vnet.location)) > 0
    ])
    error_message = "Each VNet requires a name, resource group and location."
  }

  validation {
    condition = length(distinct([
      for vnet in values(var.vnets) : jsonencode([
        lower(trimspace(vnet.resource_group_name)),
        lower(trimspace(vnet.vnet_name))
      ])
    ])) == length(var.vnets)
    error_message = "VNet names must be unique within each resource group."
  }

  validation {
    condition = alltrue([
      for vnet in values(var.vnets) : length(vnet.address_space) > 0 && alltrue([
        for cidr in vnet.address_space : can(cidrhost(cidr, 0))
      ])
    ])
    error_message = "Each virtual network requires at least one valid CIDR address space."
  }

  validation {
    condition = alltrue([
      for vnet in values(var.vnets) :
      length(distinct(vnet.address_space)) == length(vnet.address_space)
    ])
    error_message = "Each virtual network address space must contain unique CIDRs."
  }
}

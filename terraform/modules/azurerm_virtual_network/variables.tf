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
      for vnet in values(var.vnets) : length(vnet.address_space) > 0 && alltrue([
        for cidr in vnet.address_space : can(cidrhost(cidr, 0))
      ])
    ])
    error_message = "Each virtual network requires at least one valid CIDR address space."
  }
}

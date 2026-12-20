variable "resource_groups" {
  description = "Resource groups keyed by logical name."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for rg in values(var.resource_groups) :
      length(trimspace(rg.name)) > 0 && length(trimspace(rg.location)) > 0
    ])
    error_message = "Each resource group requires a name and location."
  }
}

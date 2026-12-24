mock_provider "azurerm" {}

run "reject_duplicate_cidrs" {
  command = plan

  variables {
    vnets = {
      demo = {
        vnet_name           = "vnet-demo"
        location            = "eastus"
        resource_group_name = "rg-demo"
        address_space       = ["10.0.0.0/16", "10.0.0.0/16"]
      }
    }
  }

  expect_failures = [var.vnets]
}

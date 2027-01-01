mock_provider "azurerm" {}

run "plan_two_groups" {
  command = plan

  variables {
    resource_groups = {
      dev = {
        name     = "rg-dev"
        location = "eastus"
        tags     = { Environment = "dev" }
      }
      prod = {
        name     = "rg-prod"
        location = "eastus"
      }
    }
  }

  assert {
    condition     = length(output.resource_group_names) == 2 && output.resource_group_names["dev"] == "rg-dev" && output.resource_group_names["prod"] == "rg-prod"
    error_message = "Resource group names must be keyed by logical input name."
  }

  assert {
    condition     = azurerm_resource_group.this["dev"].tags["Environment"] == "dev"
    error_message = "The supplied tag must be preserved."
  }
}

run "reject_duplicate_names" {
  command = plan

  variables {
    resource_groups = {
      a = {
        name     = "rg-demo"
        location = "eastus"
      }
      b = {
        name     = "RG-DEMO"
        location = "eastus"
      }
    }
  }

  expect_failures = [var.resource_groups]
}

mock_provider "stackit" {}

variables {
  project_id = "00000000-0000-0000-0000-000000000000"
}

run "instance_without_tokens" {
  command = plan

  variables {
    display_name   = "logs"
    retention_days = 30
  }

  assert {
    condition     = length(module.access_token.access_token_ids) == 0
    error_message = "No access token expected when access_tokens is empty."
  }
}

run "instance_with_tokens" {
  command = plan

  variables {
    display_name   = "logs"
    retention_days = 30
    access_tokens = {
      reader = { permissions = ["read"] }
      writer = { permissions = ["write"], lifetime = 30, description = "log shipper" }
    }
  }

  assert {
    condition     = length(module.access_token.access_token_ids) == 2
    error_message = "One access token per map entry expected."
  }
}

run "existing_instance_is_reused" {
  command = plan

  variables {
    create_instance = false
    instance_id     = "11111111-1111-1111-1111-111111111111"
    access_tokens   = { reader = { permissions = ["read"] } }
  }

  assert {
    condition     = output.instance_id == "11111111-1111-1111-1111-111111111111"
    error_message = "instance_id must be the provided one when create_instance = false."
  }

  assert {
    condition     = length(module.access_token.access_token_ids) == 1
    error_message = "Token expected on the existing instance."
  }
}

run "missing_display_name_fails" {
  command = plan

  module {
    source = "./modules/instance"
  }

  variables {
    retention_days = 30
  }

  expect_failures = [stackit_logs_instance.this]
}

run "tokens_without_instance_id_fail" {
  command = plan

  module {
    source = "./modules/access-token"
  }

  variables {
    access_tokens = { reader = { permissions = ["read"] } }
  }

  expect_failures = [stackit_logs_access_token.this]
}

run "invalid_permission_rejected" {
  command = plan

  variables {
    display_name   = "logs"
    retention_days = 30
    access_tokens  = { bad = { permissions = ["admin"] } }
  }

  expect_failures = [var.access_tokens]
}

run "empty_permissions_rejected" {
  command = plan

  variables {
    display_name   = "logs"
    retention_days = 30
    access_tokens  = { bad = { permissions = [] } }
  }

  expect_failures = [var.access_tokens]
}

run "zero_lifetime_rejected" {
  command = plan

  variables {
    display_name   = "logs"
    retention_days = 30
    access_tokens  = { bad = { permissions = ["read"], lifetime = 0 } }
  }

  expect_failures = [var.access_tokens]
}

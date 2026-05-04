resource "aws_organizations_organization" "this" {
  count = var.create_organization ? 1 : 0
  feature_set = "ALL"
}


resource "aws_organizations_organizational_unit" "security" {
  name      = var.ou_names.security
  parent_id = local.root_id

  lifecycle {
    precondition {
      condition     = data.aws_caller_identity.current.account_id == data.aws_organizations_organization.current.master_account_id
      error_message = "Run from the Organizations management account (current account does not match master_account_id)."
    }
  }
}

resource "aws_organizations_organizational_unit" "workloads" {
  name      = var.ou_names.workloads
  parent_id = local.root_id

  lifecycle {
    precondition {
      condition     = data.aws_caller_identity.current.account_id == data.aws_organizations_organization.current.master_account_id
      error_message = "Run from the Organizations management account."
    }
  }
}

resource "aws_organizations_organizational_unit" "workloads_sandbox" {
  name      = "4MAY_OULab_workloads_dev"
  parent_id = aws_organizations_organizational_unit.workloads.id
}
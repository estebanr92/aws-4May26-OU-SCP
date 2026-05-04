resource "aws_organizations_policy" "deny_leave_org" {
  count = var.attach_leave_org_deny_scp ? 1 : 0
  name        = "deny-leave-organization-workloads"
  description = "Lab: prevent accounts from leaving the org (example SCP)."
  type        = "SERVICE_CONTROL_POLICY"
  content = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "DenyLeaveOrganization"
        Effect   = "Deny"
        Action   = ["organizations:LeaveOrganization"]
        Resource = "*"
      }
    ]
  })
}

resource "aws_organizations_policy_attachment" "deny_leave_org_workloads" {
  count = var.attach_leave_org_deny_scp ? 1 : 0
  policy_id = aws_organizations_policy.deny_leave_org[0].id
  target_id = aws_organizations_organizational_unit.workloads.id
}
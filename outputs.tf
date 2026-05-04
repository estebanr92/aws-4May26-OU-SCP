output "organization_id" {
  value = data.aws_organizations_organization.current.id
}
output "master_account_id" {
  value = data.aws_organizations_organization.current.master_account_id
}
output "ou_security_id" {
  value = aws_organizations_organizational_unit.security.id
}
output "ou_workloads_id" {
  value = aws_organizations_organizational_unit.workloads.id
}
output "ou_workloads_sandbox_id" {
  value = aws_organizations_organizational_unit.workloads_sandbox.id
}
data "aws_caller_identity" "current" {}

data "aws_organizations_organization" "current" {
  depends_on = [aws_organizations_organization.this]
}
variable "aws_region" {
    type = string
    description = "Default aws region"
    default = "us-east-2"
}

variable "create_organization" {
  type        = bool
  description = "If true, create aws_organizations_organization. Only set to true if this account is NOT already in an org."
  default     = false
}

variable "ou_names" {
  type        = map(string)
  description = "OU names keyed by logical keys."
  default = {
    security  = "4MAY_OULab_security"
    workloads = "4MAY_OULab_workloads"
  }
}


variable "attach_leave_org_deny_scp" {
  type        = bool
  description = "Attach example SCP that denies leaving the organization to the workloads OU."
  default     = true
}
# AWS Organizations — OUs & SCPs (Terraform)

Terraform lab implementing an AWS Organizations governance skeleton: organizational units (OUs), nested OUs, and a Service Control Policy (SCP) guardrail. Built as part of an AWS SAA-C03 study track.

---

## What this builds

```
Root
├── OU: security
└── OU: workloads
      └── OU: workloads-dev (nested)
```

- **3 Organizational Units** — two top-level (security, workloads) and one nested (workloads-dev under workloads)
- **1 SCP** — denies `organizations:LeaveOrganization` on the `workloads` OU and all accounts nested below it
- **Preconditions** — Terraform validates you are running from the management account before attempting any org-level changes

---

## Key concepts covered

- `parent_id` — how OUs reference root vs other OUs to build the hierarchy
- SCP + IAM interaction — explicit Deny in an SCP always overrides IAM Allow, including AdministratorAccess
- `feature_set = "ALL"` — required to unlock SCPs; `CONSOLIDATED_BILLING` only enables billing rollup
- Management account requirement — org API calls require management account credentials; member account AdministratorAccess is not sufficient
- Terraform `count` pattern — conditional resource creation using `count = var.flag ? 1 : 0`
- `jsonencode()` — writing SCP JSON content as HCL objects

---

## Prerequisites

- AWS account that is the **management account** of an AWS Organization
- `feature_set = "ALL"` enabled on the org, and SCP policy type enabled on the root:
  ```bash
  aws organizations enable-policy-type \
    --root-id <root-id> \
    --policy-type SERVICE_CONTROL_POLICY
  ```
- Terraform >= 1.5
- AWS CLI configured with management account credentials (SSO or IAM)

---

## File structure

```
.
├── versions.tf      # Terraform CLI + AWS provider version constraints
├── providers.tf     # AWS provider configuration
├── variables.tf     # Input variables with defaults
├── data.tf          # Data sources (caller identity, org lookup)
├── locals.tf        # Computed values (root ID)
├── main.tf          # OU resources and preconditions
├── scp.tf           # SCP policy and attachment
└── outputs.tf       # Organization ID, master account ID, OU IDs
```

---

## Usage

```bash
terraform init
terraform plan
terraform apply
```

All variables have safe defaults — no `.tfvars` file needed to run.

To tear down:
```bash
terraform destroy
```

---

## Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `aws_region` | string | `us-east-1` | AWS provider region |
| `create_organization` | bool | `false` | Create org if not already in one (one-way change — use with caution) |
| `ou_names` | map(string) | `{ security, workloads }` | OU display names sent to AWS |
| `attach_leave_org_deny_scp` | bool | `true` | Toggle the example SCP on/off |

---

## Outputs

| Name | Description |
|------|-------------|
| `organization_id` | AWS Organization ID |
| `master_account_id` | Management account ID |
| `ou_security_id` | Security OU ID |
| `ou_workloads_id` | Workloads OU ID |
| `ou_workloads_sandbox_id` | Workloads-dev nested OU ID |

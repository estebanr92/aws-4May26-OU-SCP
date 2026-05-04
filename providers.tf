provider "aws" {
  region = var.aws_region
}

# ─── REFERENCE: multi-region (same cloud) ────────────────────────────────────
# provider "aws" {
#   alias  = "eu_west"
#   region = "eu-west-1"
# }
#
# Usage in a resource:
#   resource "aws_s3_bucket" "backup" {
#     provider = aws.eu_west
#     bucket   = "my-backup-bucket"
#   }

# ─── REFERENCE: multi-cloud (AWS + Azure) ────────────────────────────────────
# Requires azurerm declared in versions.tf required_providers block.
#
# provider "azurerm" {
#   features {}
#   subscription_id = var.azure_subscription_id
# }
data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role    = "full-access-role"
}
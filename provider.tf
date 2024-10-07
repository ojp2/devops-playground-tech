provider "aws" {
  region = "us-east-1"
  access_key = data.vault_aws_access_credentials.cred.access_key
  secret_key = data.vault_aws_access_credentials.cred.secret_key
}

provider "vault" {
  address = "http://35.171.188.220:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "3e3e9e86-c717-ed9d-25db-50ada78c3665"
      secret_id = "fdaf2a6f-6f3f-fc8e-78a4-93e06161cb83"
    }
  }
}

data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role = "full-access-role"
}
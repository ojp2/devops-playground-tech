provider "aws" {
  region = "us-east-1"
  access_key = data.vault_aws_access_credentials.cred.access_key
  secret_key = data.vault_aws_access_credentials.cred.secret_key
}

provider "vault" {
  address = "http://54.159.124.27:8200/"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "78f9d8ea-ef00-3c37-e27a-4f50ae8f232c"
      secret_id = "6b2a0f2c-23ae-7524-37bd-d3499933a4d5"
    }
  }
}

data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role = "full-access-role"
}
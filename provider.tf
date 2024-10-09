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
      role_id = " b6414117-6789-8c57-73bb-d8b49f53f77d"
      secret_id = "510a0604-be72-c4b5-34d7-62dcae86fcc7"
    }
  }
}

data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role = "full-access-role"
}
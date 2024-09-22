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
      role_id = "ae45ef5f-0da5-9d51-94ea-1cb6884a0f8c"
      secret_id = "5af2beea-72c8-fd0e-40fb-e0d163ef3ce6"
    }
  }
}

data "vault_aws_access_credentials" "cred" {
  backend = "aws"
  role = "full-access-role"
}
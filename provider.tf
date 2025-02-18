provider "aws" {
  region = "us-east-1"
#   access_key = data.vault_aws_access_credentials.cred.access_key
#   secret_key = data.vault_aws_access_credentials.cred.secret_key
}

# provider "vault" {
#   address = "http://35.171.188.220:8200"
#   skip_child_token = true

#   auth_login {
#     path = "auth/approle/login"

#     parameters = {
#       role_id = "6b7db4dd-fdcd-34be-ad07-f579476a19fa"
#       secret_id = "dcf67df9-a4c6-ec7f-409c-19f37dbe7dbe"
#     }
#   }
# }

# data "vault_aws_access_credentials" "cred" {
#   backend = "aws"
#   role = "full-access-role"
# }


 #aws eks update-kubeconfig --region us-east-1 --name hicloud-dev-NnPXLyvb
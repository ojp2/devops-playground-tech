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
       role_id = "f6b009f1-d5b3-3a3d-8fa5-825ec8577f55"
       secret_id = "567e7855-fa09-0cc0-c8fe-bc27e7a0bf48"
     }
   }
 }

# data "vault_aws_access_credentials" "cred" {
#   backend = "aws"
#   role = "full-access-role"
# }


 #aws eks update-kubeconfig --region us-east-1 --name hicloud-dev-NnPXLyvb
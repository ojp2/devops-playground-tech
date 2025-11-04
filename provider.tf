provider "aws" {
  region = "us-east-1"
   access_key = data.vault_aws_access_credentials.cred.access_key
   secret_key = data.vault_aws_access_credentials.cred.secret_key
}

 provider "vault" {
   address = "http://18.216.133.126:8200"
   skip_child_token = true

   auth_login {
     path = "auth/approle/login"

     parameters = {
       role_id = "f6b009f1-d5b3-3a3d-8fa5-825ec8577f5"
       secret_id = "e5a800fa-37f1-6398-d21f-59944ebed217"
     }
   }
 }

# data "vault_aws_access_credentials" "cred" {
#   backend = "aws"
#   role = "full-access-role"
# }


 #aws eks update-kubeconfig --region us-east-1 --name hicloud-dev-NnPXLyvb
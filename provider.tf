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
       role_id = "f6b009f1-d5b3-3a3d-8fa5-825ec8577f55"
       secret_id = "09a1a52d-d54d-f771-9d16-c8a102b9b7e8"
     }
   }
 }

# data "vault_aws_access_credentials" "cred" {
#   backend = "aws"
#   role = "full-access-role"
# }


 #aws eks update-kubeconfig --region us-east-1 --name hicloud-dev-NnPXLyvb
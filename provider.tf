provider "aws" {
  region = "us-east-1"
   access_key = data.vault_aws_access_credentials.cred.access_key
   secret_key = data.vault_aws_access_credentials.cred.secret_key
}

 provider "vault" {
   address = "http://18.224.72.218:8200/"
   skip_child_token = true

   auth_login {
     path = "auth/approle/login"

     parameters = {
       role_id = "e4a96b06-040d-bfab-5ace-cc86f298ef17"
       secret_id = "19a082ac-93b2-6898-bd51-f964bddad52a"
     }
   }
 }

# data "vault_aws_access_credentials" "cred" {
#   backend = "aws"
#   role = "full-access-role"
# }


 #aws eks update-kubeconfig --region us-east-1 --name hicloud-dev-NnPXLyvb
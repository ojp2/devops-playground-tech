# hcp-ecs
helm install external dns
helm upgrade -i external-dns bitnami/external-dns --namespace kube-system --set provider=aws --set aws.region=us-east-1 --set aws.zoneType=public --set txtOwnerId=hicloud-dev-bGcewlzA --set serviceAccount.name=external-dns

kubectl annotate serviceaccount external-dns eks.amazonaws.com/role-arn=arn:aws:iam::423702547620:role/externaldns -n kubesystem


helm install external-dns bitnami/external-dns \\n  --namespace kube-system \\n  --set provider=aws \\n  --set aws.region=us-east-1 \\n  --set aws.zoneType=public \\n  --set txtOwnerId=hicloud-dev-bGcewlzA\n

kubectl create serviceaccount aws-load-balancer-controller -n kube-system
kubectl annotate serviceaccount aws-load-balancer-controller eks.amazonaws.com/role-arn=arn:aws:iam::423702547620:role/AmazonEKSLoadBalancerControllerRole -n kube-system
helm upgrade -i aws-load-balancer-controller eks/aws-load-balancer-controller \\n    --set clusterName=hicloud-dev-bGcewlzA \\n    --set serviceAccount.create=false \\n    --set region=us-east-1 \\n    --set vpcId=vpc-00eb9e30f910bc067 \\n    --set serviceAccount.name=aws-load-balancer-controller \\n    -n kube-system

helm upgrade -i aws-load-balancer-controller eks/aws-load-balancer-controller --set clusterName=hicloud-dev-bGcewlzA --set serviceAccount.create=false --set region=us-east-1 --set vpcId=vpc-00eb9e30f910bc067 --set serviceAccount.name=aws-load-balancer-controller -n kube-system

kubectl annotate serviceaccount external-dns eks.amazonaws.com/role-arn=arn:aws:iam::423702547620:role/externaldns -n kubesystem

also make sure to set annotation for alb controler sa



iam
get oidc arn from iam identity providers
make sure trust relationship for roles contains the oidc arn for federated and string equals. This is for both alb controler role and external dns role

{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": {
                "Federated": "arn:aws:iam::423702547620:oidc-provider/oidc.eks.us-east-1.amazonaws.com/id/F313769670BC17D89599DCD0CFAAC8DA"  #change this###
            },
            "Action": "sts:AssumeRoleWithWebIdentity",
            "Condition": {
                "StringEquals": {
                    "oidc.eks.us-east-1.amazonaws.com/id/F313769670BC17D89599DCD0CFAAC8DA:sub": "system:serviceaccount:kube-system:aws-load-balancer-controller"  #change this##
                }
            }
        }
    ]
}


before installing argocd
helm repo add dandydeveloper https://dandydeveloper.github.io/charts/
helm dependency build


helm install argocd . -n argocd                                                       
NAME: argocd
LAST DEPLOYED: Fri Jan 17 01:11:25 2025
NAMESPACE: argocd
STATUS: deployed
REVISION: 1
TEST SUITE: None
NOTES:
In order to access the server UI you have the following options:

1. kubectl port-forward service/argocd-server -n argocd 8080:443

    and then open the browser on http://localhost:8080 and accept the certificate

2. enable ingress in the values file `server.ingress.enabled` and either
      - Add the annotation for ssl passthrough: https://argo-cd.readthedocs.io/en/stable/operator-manual/ingress/#option-1-ssl-passthrough
      - Set the `configs.params."server.insecure"` in the values file and terminate SSL at your ingress: https://argo-cd.readthedocs.io/en/stable/operator-manual/ingress/#option-2-multiple-ingress-objects-and-hosts


After reaching the UI the first time you can login with username: admin and the random password generated during the installation. You can find the password by running:

kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d

(You should delete the initial secret afterwards as suggested by the Getting Started Guide: https://argo-cd.readthedocs.io/en/stable/getting_started/#4-login-using-the-cli)
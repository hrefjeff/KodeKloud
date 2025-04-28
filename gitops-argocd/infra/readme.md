# Terraform deployment for for ArgoCD

```sh
terraform init
terraform plan
terraform apply

# Get the secret
k get secret -n argocd argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d ; echo

# If you're using KIND, port-forward
k port-forward -n argocd svc/test-argo-cd-argocd-server 8080:80
```

Open a browser and go to `localhost:8080`

* username: admin
* password: whatever you got from secret output from above


# Delete argocd

```sh
terraform destroy # then type yes

# clean up leftover resources
kubectl get crd -oname | grep --color=never 'argoproj' | xargs kubectl delete
```

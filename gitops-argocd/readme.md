# Argo CD

[Location of tutorial](https://learn.kodekloud.com/user/courses/gitops-with-argocd)

## Resources to set up argocd

http://github.com/argoproj/argo-cd/releases


```sh
kubectl get svc <service-name> -n <namespace> -o jsonpath='{.spec.type}' --watch

# patch argocd server to be type nodeport
# kubectl patch svc <service-name> -n <namespace> -p '{"spec": {"type": "NodePort","ports": [{"port": 80,"targetPort": 80,"nodePort": 30090}]}}'
kubectl patch svc test-argo-cd-argocd-server -n argocd -p '{"spec": {"type": "NodePort","ports": [{"port": 80,"targetPort": 80,"nodePort": 30090}]}}'

# change back to clusterip
kubectl patch svc test-argo-cd-argocd-server -n argocd -p '{"spec": {"type": "ClusterIP"}}'

# port forward
k port-forward -n argocd svc/test-argo-cd-argocd-server 8080:80

# Make argocd server available locally
k edit svc argocd-server -n argocd # change ClusterIP to NodePort, add nodePort to ports section

# get secret
k get secret -n argocd argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d
```

## Delete argocd

```sh
terraform destroy # then type yes
# clean up leftover resources
kubectl get crd -oname | grep --color=never 'argoproj' | xargs kubectl delete
```

# Additional Resources

https://akuity.io/blog/yet-another-take-on-integrating-terraform-with-argo-cd

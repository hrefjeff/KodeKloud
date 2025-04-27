# Argo CD

https://learn.kodekloud.com/user/courses/gitops-with-argocd

## Resources to set up argocd

http://github.com/argoproj/argo-cd/releases


```sh
kubectl get svc <service-name> -n <namespace> -o jsonpath='{.spec.type}' --watch

# patch argocd server to be type nodeport
kubectl patch svc <service-name> -n <namespace> -p '{"spec": {"type": "NodePort","ports": [{"port": 80,"targetPort": 80,"nodePort": 30090}]}}'

# Make argocd server available locally
k edit svc argocd-server -n argocd # change ClusterIP to NodePort, add nodePort to ports section

# get secret
k get secret -n argocd argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d
```

# Additional Resources

https://akuity.io/blog/yet-another-take-on-integrating-terraform-with-argo-cd
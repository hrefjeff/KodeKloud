# Argo CD

[Location of tutorial](https://learn.kodekloud.com/user/courses/gitops-with-argocd)

## Resources to set up argocd

http://github.com/argoproj/argo-cd/releases


```sh
export SVC_NAME="argocd-server"
export NAMESPACE="argocd"

kubectl get svc $SVC_NAME -n $NAMESPACE -o jsonpath='{.spec.type}' --watch

# patch argocd server to be type nodeport
kubectl patch svc $SVC_NAME -n $NAMESPACE -p '{"spec": {"type": "NodePort","ports": [{"port": 80,"targetPort": 80,"nodePort": 30090}]}}'

# port forward
k port-forward -n argocd svc/$SVC_NAME 8080:8080

# Make argocd server available locally
k edit svc $SVC_NAME -n $NAMESPACE # change ClusterIP to NodePort, add nodePort to ports section

# get secret
k get secret -n $NAMESPACE argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d ; echo

# # change back to clusterip
# kubectl patch svc $SVC_NAME -n argocd -p '{"spec": {"type": "ClusterIP"}}'
```


## CLI Deploy app

```sh
argocd app create solar-system-app-2 \
--repo https://3000-port-yz5qopn64u7h25bq.labs.kodekloud.com//bob/gitops-argocd.git \
--path ./solar-system \
--dest-namespace solar-system \
--dest-server https://kubernetes.default.svc

argocd app sync solar-system-app-2

argocd app list
```

# ArgoCD Intermediate

The timeout for reconciliation is default to 3mins.

You can create a webhook in your repo that will push an event to the argocd repo server and get it to pull the changes from the git repo

Create a webhook and make application/json post requestion

FAQ for changing changes

https://argo-cd.readthedocs.io/en/stable/faq/#how-often-does-argo-cd-check-for-changes-to-my-git-or-helm-repository/


```sh
# change reconcile time
kubectl edit configmaps argocd-cm -n argocd
```

Add following to `data` field

```yaml
data:
  timeout.reconciliation: 60s
```

## SyncStrats

* Manual or Auto sync
* Auto-pruning resources
* Self-Healing of cluster

## App of Apps

# Additional Resources

https://akuity.io/blog/yet-another-take-on-integrating-terraform-with-argo-cd




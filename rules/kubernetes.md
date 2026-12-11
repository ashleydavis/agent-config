# Kubernetes rules

These rules apply to any work with a Kubernetes cluster: `kubectl`, `helm` or any other way of calling a cluster.

When a pod or container has been killed, or might have been, also read [oomkills.md](oomkills.md).

When writing or changing a Helm chart or its values, also read [helm.md](helm.md).

- Before running `kubectl` or `helm` commands, run `kubectl config current-context` to check which cluster the shell is pointed at. A context left over from earlier work sends every command to the wrong cluster, and the output can look normal, so the mistake isn't seen.
- Never change a Kubernetes cluster, and never ask to. Only run commands that read, such as `kubectl get`, `kubectl describe` and `kubectl logs`, and never `apply`, `delete`, `edit`, `scale`, `rollout restart`, `helm install` or `helm upgrade`. Changes to a cluster go through the project's own deploy process, such as ArgoCD or a workflow. A change made directly is invisible to that process: it can be undone at the next sync without anyone knowing, and nobody reviewed it.

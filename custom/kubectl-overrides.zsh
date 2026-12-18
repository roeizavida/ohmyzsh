###############################################
# Functions
###############################################
function get_k8s_secret()
{
    secret=$1
    namespace=$2
    if [ -z "$namespace" ]
    then
        kubectl get secret $secret -o json | jq .data | jq -r 'to_entries[] | "\(.key): \(.value | @base64d)\n"'
    else
        kubectl get secret $secret -n $namespace -o json | jq .data | jq -r 'to_entries[] | "\(.key): \(.value | @base64d)\n"'
    fi
}

function k8s_yaml_to_json()
{
    kubectl create --dry-run=client -o json -f $1 | \
    jq -s '{kind: "List", apiVersion: "v1", metadata: {}, items: .}' | \
    jq "del(
        .items[].status,
        .items[].metadata.annotations.\"deployment.kubernetes.io/revision\",
        .items[].metadata.annotations.\"kubectl.kubernetes.io/last-applied-configuration\",
        .items[].metadata.annotations.\"field.cattle.io/publicEndpoints\",
        .items[].metadata.creationTimestamp,
        .items[].metadata.resourceVersion,
        .items[].metadata.selfLink,
        .items[].metadata.uid,
        .items[].metadata.generation,
        .items[].spec.template.metadata.creationTimestamp)"
}

###############################################
# Aliases
###############################################
# Kubectx
alias ktx=kubectx
alias kns=kubens

alias ke='kubectl edit'
alias kp='kubectl patch'
alias ks='kubectl scale'
alias kr='kubectl replace'
alias kro='kubectl rollout'
alias koj='kubectl -o json'
alias koy='kubectl -o yaml'
alias kgp='kubectl get pod'
alias kgpa='kubectl get pod --all-namespaces'
alias kgpw='kubectl get pod --watch'
alias kgpaw='kubectl get pod --all-namespaces --watch'
alias kgpwide='kubectl get pod -o wide'
alias kgpawide='kubectl get pod --all-namespaces -o wide'
alias kep='kubectl edit pod'
alias kdp='kubectl describe pod'
alias kdelp='kubectl delete pod'
alias kgpi='kubectl get pod --output=custom-columns="NAMESPACE:.metadata.namespace,NAME:.metadata.name,STATUS:.status.phase,AGE:.status.startTime,IMAGE:.spec.containers[*].image"'

# get pod by label: kgpl "app=myapp" -n myns
alias kgpl='kubectl get pod -l'
alias kgpal='kubectl get pod --all-namespaces -l'

# get pod by namespace: kgpn kube-system"
alias kgpn='kubectl get pod -n'
alias kgs='kubectl get service'
alias kgsa='kubectl get service --all-namespaces'
alias kgsw='kubectl get service --watch'
alias kgsaw='kubectl get service --all-namespaces --watch'
alias kgswide='kubectl get service -o wide'
alias kgsawide='kubectl get service --all-namespaces -o wide'
alias kes='kubectl edit service'
alias kds='kubectl describe service'
alias kdels='kubectl delete service'
alias kgcm='kubectl get configmap'
alias kgcma='kubectl get configmap --all-namespaces'
alias kgsecd='get_k8s_secret'
alias kgdw='kubectl get deployment --watch'
alias kgdaw='kubectl get deployment --all-namespaces --watch'
alias kgdwide='kubectl get deployment -o wide'
alias kgdawide='kubectl get deployment --all-namespaces -o wide'
alias kgdi='kubectl get deployment --output=custom-columns="NAMESPACE:.metadata.namespace,NAME:.metadata.name,IMAGE:.spec.template.spec.containers[*].image"'

# ReplicaSet Management
alias kgrsa='kubectl get replicaset --all-namespaces'

# Rollout management.
alias kgssw='kubectl get statefulset --watch'
alias kgssaw='kubectl get statefulset --all-namespaces --watch'
alias kgsswide='kubectl get statefulset -o wide'
alias kgssawide='kubectl get statefulset --all-namespaces -o wide'
alias kgssi='kubectl get statefulset --output=custom-columns="NAMESPACE:.metadata.namespace,NAME:.metadata.name,IMAGE:.spec.template.spec.containers[*].image"'
alias klfa='kubectl logs -f --all-containers'
alias klf1h='kubectl logs -f --since 1h'
alias klf1m='kubectl logs -f --since 1m'
alias klf1s='kubectl logs -f --since 1s'
alias kgnowide='kubectl get nodes -o wide'

# PV management.
alias kgpv='kubectl get pv'
alias kgpva='kubectl get pv --all-namespaces'
alias kgpvw='kubectl get pv --watch'
alias kgpvaw='kubectl get pv --all-namespaces --watch'
alias kepv='kubectl edit pv'
alias kdpv='kubectl describe pv'
alias kdelpv='kubectl delete pv'

alias kgpvcw='kubectl get pvc --watch'
alias kgpvcaw='kubectl get pvc --all-namespaces --watch'

alias kdsa="kubectl describe serviceaccount"
alias kdelsa="kubectl delete serviceaccount"
alias kgdsw='kubectl get daemonset --watch'

# Knative management.
alias kgksi='kubectl get ksvc --output=custom-columns="NAMESPACE:.metadata.namespace,NAME:.metadata.name,READY:.status.conditions[?(@.type==\"Ready\")].status,URL:.status.url,IMAGE:.spec.template.spec.containers[*].image,LATESTCREATED:.status.latestCreatedRevisionName,LATESTREADY:.status.latestReadyRevisionName"'

# Delete all resources (run as "kdela --context <CONTEXT> -n <NAMESPACE> -l <KEY=VALUE>")
alias kdela='kubectl delete configmap,secret,deployment,statefulset,daemonset,service,ingress,job,cronjob,pod,replicaset'
alias kdelapurge='kubectl delete configmap,secret,deployment,statefulset,daemonset,service,ingress,job,cronjob,pod,replicaset,persistentvolumeclaim'

###############################################
# KJ, KJX and KY syntax colors
###############################################
kubectl_syntax_dir=${${(%):-%x}:A:h}/kubectl

if (( $+commands[jq] )); then
  source "${kubectl_syntax_dir}/kj_aliases.zsh"
fi
if (( $+commands[fx] )); then
  source "${kubectl_syntax_dir}/kjx_aliases.zsh"
fi
if (( $+commands[yh] )); then
  source "${kubectl_syntax_dir}/ky_aliases.zsh"
fi
unset kubectl_syntax_dir

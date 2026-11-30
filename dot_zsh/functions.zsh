paralus_update() {
  pctl kubeconfig download | kubectl split-config -o ~/dev/vshn/kubeconfigs/CLUSTER.kubeconfig -s appuio-lab -
}

k8s_cluster() {
  if [ ${#@[@]} -lt 1 ]; then
    echo "Usage: k8s_cluster switch CLUSTER"
    return
  fi
  CLUSTER_DIR=${HOME}/dev/vshn/kubeconfigs
  export KUBECONFIG=${CLUSTER_DIR}/${1}.kubeconfig
}

mariadb_state () {
  if [ -z "$1" ]
  then
    echo "mariadb-0:"
    kubectl exec mariadb-0 -it -c mariadb -- bash -c "mariadb -u root --password=\$MARIADB_ROOT_PASSWORD -e \"SHOW STATUS LIKE 'wsrep_%';\"" | grep --color=auto "cluster_size\|cluster_status\|connected\|evs_state\|local_state_comment"
    echo "====================="
    echo "mariadb-1:"
    kubectl exec mariadb-1 -it -c mariadb -- bash -c "mariadb -u root --password=\$MARIADB_ROOT_PASSWORD -e \"SHOW STATUS LIKE 'wsrep_%';\"" | grep --color=auto "cluster_size\|cluster_status\|connected\|evs_state\|local_state_comment"
    echo "====================="
    echo "mariadb-2:"
    kubectl exec mariadb-2 -it -c mariadb -- bash -c "mariadb -u root --password=\$MARIADB_ROOT_PASSWORD -e \"SHOW STATUS LIKE 'wsrep_%';\"" | grep --color=auto "cluster_size\|cluster_status\|connected\|evs_state\|local_state_comment"
    echo "====================="
  else
    kubectl exec mariadb-$1 -it -c mariadb -- bash -c "mariadb -u root --password=\$MARIADB_ROOT_PASSWORD -e \"SHOW STATUS LIKE 'wsrep_%';\"" | grep --color=auto "cluster_size\|cluster_status\|connected\|evs_state\|local_state_comment"
  fi
}

argo_syn () 
{ 
    kubectl "$@" -n syn get secret steward -o jsonpath='{.data.token}' | base64 -d | wl-copy;
    servicename=argocd-server;
    if ! kubectl -n syn get svc "$servicename" &> /dev/null; then
        servicename=syn-argocd-server;
    fi;
    kubectl "$@" -n syn port-forward "svc/$servicename" 8888:80 &
}

sshop_update () {
    cp ~/.ssh/sshop_config ~/.ssh/sshop_config.previous &&
    ssh management2.corp.vshn.net -- "sshop --output-archive /dev/stdout" | tar -C ~ -xvzf - &&
    diff -u ~/.ssh/sshop_config.previous ~/.ssh/sshop_config
}

unalias kds 2>/dev/null
\kds () {
    if [ -z "$1" ]; then
        echo "Usage: kds SECRET [-n NAMESPACE] [kubectl args...]"
        return 1
    fi
    kubectl get secret "$@" -o json | jq -r '.data | to_entries[] | "\(.key): \(.value | @base64d)"'
}

kac() {
  local -a clusters
  clusters=(${(f)"$(commodore catalog list -ojson | jq -r '.[]|select(.compileMeta.instances["appcat"]!=null)|.id')"})
  (( ${#clusters} )) || { print -u2 "appcat-each: no appcat clusters found"; return 1; }
  kharon shell --each "${clusters[@]}" -- sh -c "${(j: :)${(qq)@}}"
}

kac() {
  case $1 in
    get|describe|logs|top|explain|api-resources|api-versions|version) ;;
    *) print -u2 "kac: '${1:-}' not allowed, read-only verbs only"; return 1 ;;
  esac
  local -a clusters
  clusters=(${(f)"$(commodore catalog list -ojson | jq -r '.[]|select(.compileMeta.instances["appcat"]!=null)|.id')"})
  (( ${#clusters} )) || { print -u2 "kac: no appcat clusters found"; return 1; }
  kharon shell --each "${clusters[@]}" -- sh -c "kubectl ${(j: :)${(qq)@}}"
}

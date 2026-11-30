# matches case insensitive for lowercase
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# pasting with tabs doesn't perform completion
zstyle ':completion:*' insert-tab pending

_k8s_cluster() { 
  local - a cluster
  local kubeconfig_dir=${HOME}/dev/vshn/kubeconfigs

  clusters=(${^kubeconfig_dir}/*.kubeconfig(N:t:r))

  _describe 'clusters' clusters
}
compdef _k8s_cluster k8s_cluster

# Complete kds like "kubectl get secret ..."
# Absolute path: _kubectl word-splits words[1] and the kubectl alias must not apply
_kds () {
  words=("$commands[kubectl]" get secret "${(@)words[2,-1]}")
  (( CURRENT += 2 ))
  _kubectl "$@"
}
compdef _kds kds

# Reuse kubectl completion for kac
_kac() {
  words[1]=$commands[kubectl]
  _kubectl "$@"
}
compdef _kac kac

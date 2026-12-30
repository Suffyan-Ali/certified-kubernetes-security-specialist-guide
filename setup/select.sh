# Source this from the repository root. A failed selection leaves k disabled.
k() { echo 'No CKS context selected' >&2; return 1; }
case "$1" in core|net) ;; *) echo 'Choose core or net' >&2; return 1;; esac
export CKS_NAME="cks-$1"
export CKS_CONTEXT="kind-$CKS_NAME"
export KUBECONFIG="$HOME/.local/state/cks-workshop/$CKS_NAME.kubeconfig"
test -s "$KUBECONFIG" || { echo 'Build the cluster first.' >&2; return 1; }
test "$(kubectl config current-context)" = "$CKS_CONTEXT" || { echo 'Context mismatch.' >&2; return 1; }
kubectl --context "$CKS_CONTEXT" get ns workshop >/dev/null || return 1
k() { kubectl --context "$CKS_CONTEXT" --namespace workshop "$@"; }
echo "Lab $CKS_CONTEXT / workshop"

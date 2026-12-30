# 26 · Record and interpret Kubernetes API activity

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/25-immutable.md) · [Next](../practice/mock-a.md)

**Monitoring, Logging and Runtime Security** · [Lab 26](26-lab.md) · [Verification](26-lab.md#verification)

## What you will learn

Design an audit policy that records security decisions while limiting sensitive content. Filter records by request, actor and response.

## Start with a problem

An operator needs to know who changed a configuration. Application logs show a restart but cannot identify the API caller. The API server audit trail can provide the missing link.

## Key terms

- **Audit policy** chooses what the API server records. A **backend** stores or forwards the events.
- An **audit ID** connects stages of one request.
- An **impersonated user** can differ from the authenticated identity that made the request.

## How it works

The API server evaluates audit rules in order and uses the first match. None omits the event. Metadata records who requested an action and on what resource. Request can add a request body. RequestResponse can also include the reply. Broad body logging can expose Secrets, tokens and personal data. Metadata can still include sensitive request paths or query strings.

A request may have RequestReceived, ResponseStarted for long-running calls, ResponseComplete or Panic stages. Filtering to completed responses makes simple counts clearer. A watch may stay open for a long time. Keep other stages when investigating failures. Do not count every stage as a separate request.

In [the lab policy](audit-policy.yaml) the first rule protects Secrets and token requests from detailed logging. The next captures RBAC changes across namespaces. A third includes ordinary workshop requests. The final rule drops the rest to keep the lab small. The kind patch mounts the policy read-only and provides a writable log path. Rotation bounds local retention. A centralized backend provides a second place to look after a node incident.

## Read the configuration

- `omitStages` reduces duplicate early events. `resources` uses API group plus resource, including subresources.
- `user.username` identifies the authenticated caller. `impersonatedUser.username` shows the represented identity when present.
- `responseStatus.code` records the result. Match it to verb, object reference, timestamp and audit ID. Events from kubectl get events are a separate stream.

## Practice the control

[Run the lab and inspect the commands](26-lab.md#procedure). Trace successful and refused requests. [Check the expected result](26-lab.md#verification) and [resolve common failures](26-lab.md#troubleshooting).

## Production considerations

Restrict access to audit stores. Monitor gaps, dropped records, retention and time synchronization. For a static Pod change keep backups outside its watched folder. Test on one disposable control plane before extending a policy.

## CKS practice tip

Keep the first matching rule in mind. Check both command-line flags and mounted paths. A valid policy file that the API server cannot read produces no useful audit trail.

[Two exercises](../practice/exercises.md#unit-26) · [Solutions](../practice/answers.md#unit-26)

## Official references

- [Auditing](https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/)
- [kind – Auditing](https://kind.sigs.k8s.io/docs/user/auditing/)
- [kubeadm Configuration (v1beta4)](https://kubernetes.io/docs/reference/config-api/kubeadm-config.v1beta4/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/25-immutable.md) · [Next](../practice/mock-a.md)

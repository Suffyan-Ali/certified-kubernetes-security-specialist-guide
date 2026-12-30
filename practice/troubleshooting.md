# Troubleshooting by symptom

[Home](../README.md) · [Commands](commands.md) · [Practice](exercises.md)

First write one failing operation precisely. “Guest cannot open shop on port 80 from workshop” is more useful than “network broken.” Keep the test constant. Change one layer at a time.

| Symptom | First check | Likely cause and next safe action |
|---|---|---|
| Lab helper refuses access | `kubectl config current-context` and the lab file location | Wrong shell or missing lab. Stop and source the correct helper after building the lab. |
| API is unreachable | `kind get clusters` and `docker ps -a` | Check local controller health, mount path and API startup logs before editing credentials. |
| Certificate error | Hostname, SAN, trust chain and clock | Repair the certificate or CA selection. Keep verification on. |
| 401 or anonymous user | `k auth whoami`, token issuer, audience and expiration | Renew through the approved provider. Do not print a token. |
| 403 with an RBAC message | `k auth can-i` for the exact resource, verb and identity | Check namespace, API group, subresource and subject spelling. Grant only the missing action. |
| 403 after a yes | Server dry run, quota usage, namespace labels and rejection message | A quota, admission policy or security standard may reject the object. Fix the specified field. |
| Deployment exists but Pods do not | Deployment and ReplicaSet events | A later Pod create may fail admission. Correct the controller template. |
| Pending | `k describe pod ledger` and node labels | Check requests, taints, runtime class, volume claims and node readiness. A creation rejected by quota would have no Pod at all. |
| ImagePullBackOff | Pod events and exact image reference | Check registry access, image name, platform and digest. Never swap in an unverified image to get a green status. |
| CrashLoopBackOff | Previous container logs, exit reason and writable paths | Check UID, required file permissions and missing configuration. Add a dedicated volume only for the required path. |
| DNS fails after deny | Pod resolver, CoreDNS labels and port 53 | Inspect both UDP and TCP paths and any local DNS cache. Test the direct Pod port separately. |
| DNS works but HTTP times out | Service endpoints, target port, policy on both ends | Compare reader and guest from new connections. Verify the network agent supports enforcement. |
| Guest is still allowed | All policies selecting the source and target | Another allow can still match. Narrow it. Check whether testing an old connection. |
| Ingress returns 404 or 503 | Class, host, path, controller and ready endpoints | A route mismatch and an empty backend require different repairs. Check controller events. |
| AppArmor fails to load | Kernel support and exact profile name on the selected node | Check profile syntax and distribution paths. Do not turn off host protection. |
| Secret file stays stale | Key selection, mount type and how the process reads it | Wait for projected updates. A subPath mount or environment value needs recreation. Reopen cached files. |
| Scan finishes with no packages | Artifact ID, database, language support and build type | Inspect SBOM coverage. An empty inventory is not evidence of safety. |
| Missing runtime alerts | Sensor health, event source, rule file, external command | Validate the rule and test one known harmless marker with a separate control. |
| Audit query finds nothing | Stage, namespace, first matching rule, log sink and rotation | Generate one authorized trial request. Widen only the query window and check the right API server. |
| Drain stalls | PodDisruptionBudget status, local data, owners, spare capacity | Stop. Provide capacity or schedule maintenance. Never force deletion as an automatic repair. |

## Worked diagnosis

A reader gets a 403 after an application deployment. First identify where the response came from. An application proxy can return its own 403. Find the request in the API audit stream or the app access logs. If the app handled it, adding Kubernetes permissions may only increase risk. If the API handled it, use the recorded identity, resource, namespace and verb for an authorization check. Next inspect the admission message for a write. After the repair replay that one call and a neighboring action that should remain forbidden.

## If a control-plane change fails

Use the dedicated VM console. Preserve the old file outside the static manifest directory. The kubelet can read additional files left there. Review kubelet service logs and container status. Restore the last known-good configuration at the original path with its correct ownership. Check API readiness, then the application. If the change affected stored data or cluster versions, use the [coordinated recovery plan](../setup/upgrade.md#recovery) instead. Recreate disposable kind clusters from source.

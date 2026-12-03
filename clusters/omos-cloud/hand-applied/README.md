# Hand-applied objects of omos-cloud (saved 2026-12-03)

These objects were applied to the cluster by hand (kubectl or a Helm CLI) and were not tracked by Argo CD or in this repo at `main` 837aa112. They are saved here so deleting the cluster loses nothing. Source: `CLUSTER-GITOPS-AUDIT.md` section (b) and the raw export of 2026-12-03 (private, kept outside Git).

Nothing in this folder is applied by Argo CD. It is a record, not a Kustomize or Argo path. Do not point an Application at it. To use an object, move it into the right `platform/<app>` directory in its own reviewed PR.

Layout: one YAML per object, grouped by namespace (`_cluster/` for cluster-scoped objects). Each file is cleaned for re-apply: `status`, `uid`, `resourceVersion`, `creationTimestamp`, `managedFields`, `generation`, `ownerReferences`, `last-applied-configuration` annotations and Service `clusterIP`s are removed.

Also saved, in other folders: the Argo `app-of-apps` and the `default` AppProject, and the standby state (`../live-state/`), and the non-Kubernetes layer (`../digitalocean/`).

## Counts

- Committed here: 57 objects.
- Committed in `../live-state/argo/`: 2 objects (`app-of-apps`, AppProject `default`).
- Deliberately not committed: 2 ConfigMaps (below), all Secrets, 24 VolumeSnapshotContents, StatefulSet PVCs. Reasons below.
- The audit said "about 47". Its list groups some items (for example "the sealed-secrets RBAC and Services", "9 ClickHouse ConfigMaps") and counts the cluster-scoped objects separately; this folder lists every one.

## Not committed (secret material)

Both are plain ConfigMaps that hold credentials. They are saved only in the local export (`cluster-export-2026-12-03/takserver/configmaps.yaml`, owner-only permissions) and must also go into the founder's secrets folder:

| Object | Why it is withheld |
|---|---|
| `takserver/ConfigMap cert-migration` | TAK private keys (`admin.key`, `takserver.key`, `user.key`), CSRs and JKS/PKCS12 keystores (`admin.jks` ...). Losing the TAK CA means every iTAK/ATAK device needs a new data package |
| `takserver/ConfigMap tak-userauth` | `UserAuthenticationFile.xml` with TAK user accounts, several with plaintext passwords (`passwordHashed="false"`) and one bcrypt hash |

Also not committed, by design: every Kubernetes `Secret` (the founder is saving all of them separately), the 4 sealing-key Secrets in `kube-system`, `tak-keystores`, and so on. The SealedSecret below is ciphertext and is safe by design.

Redacted instead of withheld: `nats/ConfigMap nats-config` had bcrypt password hashes of the NATS users; they are replaced with `<REDACTED-BCRYPT-HASH>`. The unredacted copy is in the local export.

## What each object is

"Argo-managed?" says whether it should become a real manifest in `platform/`. **Review** marks the ones a human must look at first.

| Namespace | Kind | Name | What it is | Why it was hand-applied (inference) | Argo-managed? | Review |
|---|---|---|---|---|---|---|
| nats | ConfigMap | `nats-config` | NATS server config rendered by the Helm chart (hashes redacted) | NATS is installed with the Helm CLI, not Argo (REBUILD gap G3) | Yes, as Helm values in an Argo app; passwords stay in a SealedSecret | Redacted copy, not directly re-appliable. Auth hashes withheld |
| nats | ConfigMap | `nats-metrics-scrape-script` | Python script that scrapes NATS metrics into ClickHouse | Part of the same Helm release | Yes, with the NATS app | Only env var names inside, no values |
| nats | Service | `nats` | NATS client Service | Helm CLI release | Yes, with the NATS app |  |
| nats | Service | `nats-headless` | NATS StatefulSet headless Service | Helm CLI release | Yes, with the NATS app |  |
| nats | PodDisruptionBudget | `nats` | PDB for the NATS pods | Helm CLI release | Yes, with the NATS app |  |
| takserver | PodDisruptionBudget | `takserver-api` | PDB for takserver-api | Git has `platform/takserver/pdbs.yaml` but it was applied by kubectl | Yes, make Argo apply `pdbs.yaml` |  |
| takserver | PodDisruptionBudget | `takserver-config` | PDB for takserver-config | Git has `platform/takserver/pdbs.yaml` but it was applied by kubectl | Yes, make Argo apply `pdbs.yaml` |  |
| takserver | PodDisruptionBudget | `takserver-messaging` | PDB for takserver-messaging | Git has `platform/takserver/pdbs.yaml` but it was applied by kubectl | Yes, make Argo apply `pdbs.yaml` |  |
| takserver | PodDisruptionBudget | `takserver-plugins` | PDB for takserver-plugins | Git has `platform/takserver/pdbs.yaml` but it was applied by kubectl | Yes, make Argo apply `pdbs.yaml` |  |
| monitoring | Ingress | `grafana` | Tailscale Ingress for Grafana | Applied by hand while the monitoring app was paused | Yes, add to `platform/monitoring` | Check host name before reuse (tailnet-specific) |
| monitoring | PodDisruptionBudget | `grafana` | PDB for Grafana | Hand-applied | Yes, add to `platform/monitoring` |  |
| monitoring | PodDisruptionBudget | `prometheus-operator` | PDB for prometheus-operator | Hand-applied | Yes, add to `platform/monitoring` |  |
| ops | SealedSecret | `offsite-copy-credentials` | Encrypted rclone credentials for the Spaces offsite copy (SealedSecret, ciphertext only) | Applied with kubectl because the parent app was paused | Yes, but re-seal for the new cluster key | **Review.** Live ciphertext differs from `platform/backups/sealed/ops-offsite-copy-credentials.yaml` on main. Encrypted for this cluster only; useless without the sealing key |
| kube-system | Service | `sealed-secrets-controller` | Sealed Secrets controller Service | kubectl-applied add-on; the Deployment is in Git via `platform-core` | Yes, with the sealed-secrets install |  |
| kube-system | Service | `sealed-secrets-controller-metrics` | Metrics Service for the controller | Same | Yes, with the sealed-secrets install |  |
| kube-system | Service | `metrics-server` | metrics-server Service | kubectl-applied metrics-server add-on (Deployment is in Git via `platform-metrics-server`) | Yes, with `platform-metrics-server` |  |
| kube-system | Role | `sealed-secrets-key-admin` | Lets the controller manage its key Secrets | Same | Yes, with the sealed-secrets install |  |
| kube-system | Role | `sealed-secrets-service-proxier` | Lets users reach the controller through the API proxy (for `kubeseal`) | Same | Yes, with the sealed-secrets install |  |
| kube-system | RoleBinding | `sealed-secrets-controller` | Binds the controller to its key-admin Role | Same | Yes, with the sealed-secrets install |  |
| kube-system | RoleBinding | `sealed-secrets-service-proxier` | Binds the proxier Role (to authenticated users) | Same | Yes, with the sealed-secrets install | Check who it grants to |
| kube-system | RoleBinding | `metrics-server-auth-reader` | Lets metrics-server read the auth config map | Same | Yes, with `platform-metrics-server` |  |
| kube-system | ServiceAccount | `metrics-server` | metrics-server ServiceAccount | Same | Yes, with `platform-metrics-server` |  |
| kube-system | ConfigMap | `etc-clickhouse-operator-confd-files` | ClickHouse operator config files (from the Helm chart) | Operator installed without Argo tracking | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-clickhouse-operator-configd-files` | ClickHouse operator config files (from the Helm chart) | Operator installed without Argo tracking | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-clickhouse-operator-files` | ClickHouse operator main config.yaml | Same | Yes, with `platform-clickhouse-operator` | Contains upstream default `password: "default"` and comments; no real credentials |
| kube-system | ConfigMap | `etc-clickhouse-operator-templatesd-files` | ClickHouse operator config files (from the Helm chart) | Operator installed without Argo tracking | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-clickhouse-operator-usersd-files` | ClickHouse operator config files (from the Helm chart) | Operator installed without Argo tracking | Yes, with `platform-clickhouse-operator` | usersd and the main config mention passwords only as upstream defaults or comments |
| kube-system | ConfigMap | `etc-keeper-operator-confd-files` | ClickHouse Keeper operator config files | Same | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-keeper-operator-configd-files` | ClickHouse Keeper operator config files | Same | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-keeper-operator-templatesd-files` | ClickHouse Keeper operator config files | Same | Yes, with `platform-clickhouse-operator` |  |
| kube-system | ConfigMap | `etc-keeper-operator-usersd-files` | ClickHouse Keeper operator config files | Same | Yes, with `platform-clickhouse-operator` |  |
| (cluster) | CiliumClusterwideNetworkPolicy | `deny-imds-egress` | Blocks every pod from the cloud metadata address (169.254.169.254) unless it opts in | Guard made by hand on 2026-10-18 (security hardening) | Yes, a security guard worth keeping in `platform/security` | DO-specific (metadata service); drop or adapt off DigitalOcean. Carries a `doks.digitalocean.com/managed` label, check DOKS does not own it |
| (cluster) | ValidatingAdmissionPolicy | `deny-system-rbac-deletion` | Refuses deleting system RBAC objects | Guard made by hand on 2026-10-18 | Yes, `platform/security` |  |
| (cluster) | ValidatingAdmissionPolicy | `warn-on-node-deletion` | Warns when someone deletes a node | Guard made by hand on 2026-10-18 | Yes, `platform/security` |  |
| (cluster) | ValidatingAdmissionPolicyBinding | `deny-system-rbac-deletion-binding` | Binds the RBAC-deletion policy | Same | Yes, with its policy |  |
| (cluster) | ValidatingAdmissionPolicyBinding | `warn-on-node-deletion-binding` | Binds the node-deletion warning | Same | Yes, with its policy |  |
| (cluster) | ProxyGroup | `egress` | Tailscale ProxyGroup for egress (reach tailnet targets from pods) | Git declares only the ingress ProxyGroup; this one was added by hand | Maybe: Tailscale is being replaced (Headscale, D-025) | Review whether it is still needed |
| tailscale | ServiceAccount | `egress` | Created by the Tailscale operator for the egress ProxyGroup | Operator-generated | No, the operator recreates it | Saved for reference only |
| tailscale | Role | `egress` | Same, operator-generated | Operator-generated | No | Reference only |
| tailscale | RoleBinding | `egress` | Same, operator-generated | Operator-generated | No | Reference only |
| tailscale | StatefulSet | `egress` | Proxy pods of the egress ProxyGroup | Operator-generated | No | Reference only (ownerReferences removed) |
| (cluster) | ClusterRole | `secrets-unsealer` | Lets a subject read Secrets / use the unsealer (Sealed Secrets) | Sealed Secrets install by hand | Yes, with the sealed-secrets install | Review the granted verbs |
| (cluster) | ClusterRole | `authentik-authentik` | Authentik chart ClusterRole | Helm chart output not tracked by Argo labels | No, the chart creates it | Reference only |
| (cluster) | ClusterRoleBinding | `sealed-secrets-controller` | Binds the controller ServiceAccount to its ClusterRole | Same | Yes, with the sealed-secrets install |  |
| (cluster) | ClusterRoleBinding | `metrics-server:system:auth-delegator` | metrics-server auth delegation | metrics-server add-on applied by hand | Yes, with `platform-metrics-server` |  |
| (cluster) | ClusterRoleBinding | `authentik-authentik` | Authentik chart ClusterRoleBinding | Same | No, the chart creates it | Reference only |
| (cluster) | ClusterRoleBinding | `kubernetes-dashboard-admin` | Binds ServiceAccount `kube/kubernetes-dashboard` to **cluster-admin** | Made by hand on 2026-09-29, likely to get the Kubernetes Dashboard working | **No. Delete it, do not re-apply** | **REVIEW BEFORE ANY REBUILD.** Full cluster admin for a dashboard account. Kept here only as a record |
| (cluster) | StorageClass | `do-block-storage` | DOKS-provided StorageClass (CSI `dobs.csi.digitalocean.com`) | Provided by DOKS; manifests reference the first two | Yes on any new cluster, with the same names (see `digitalocean/README.md`) | DO-specific driver; swap the provisioner elsewhere |
| (cluster) | StorageClass | `do-block-storage-retain` | DOKS-provided StorageClass (CSI `dobs.csi.digitalocean.com`) | Provided by DOKS; manifests reference the first two | Yes on any new cluster, with the same names (see `digitalocean/README.md`) | DO-specific driver; swap the provisioner elsewhere |
| (cluster) | StorageClass | `do-block-storage-xfs` | DOKS-provided StorageClass (CSI `dobs.csi.digitalocean.com`) | Provided by DOKS; manifests reference the first two | Yes on any new cluster, with the same names (see `digitalocean/README.md`) | DO-specific driver; swap the provisioner elsewhere |
| (cluster) | StorageClass | `do-block-storage-xfs-retain` | DOKS-provided StorageClass (CSI `dobs.csi.digitalocean.com`) | Provided by DOKS; manifests reference the first two | Yes on any new cluster, with the same names (see `digitalocean/README.md`) | DO-specific driver; swap the provisioner elsewhere |
| onemind-data | Backup | `credential-check-20261009` | CNPG Backup record (manual, named point in time) | Made by hand before risky changes | No, a record, not config | Record only. The backup data lives in the Spaces bucket; **the first two are your only copies of those points in time** |
| onemind-data | Backup | `post-pg17-20261108` | CNPG Backup record (manual, named point in time) | Made by hand before risky changes | No, a record, not config | Record only. The backup data lives in the Spaces bucket; **the first two are your only copies of those points in time** |
| onemind-data | Backup | `sprint-pre-replica-recovery-20261024` | CNPG Backup record (manual, named point in time) | Made by hand before risky changes | No, a record, not config | Record only. The backup data lives in the Spaces bucket; **the first two are your only copies of those points in time** |
| onemind-data | Backup | `stac-sync-preflight-20261028` | CNPG Backup record (manual, named point in time) | Made by hand before risky changes | No, a record, not config | Record only. The backup data lives in the Spaces bucket; **the first two are your only copies of those points in time** |
| velero | Backup | `pre-nodes-down-20261116-p4zm7` | Velero Backup record (manual) | Made by hand | No, a record, not config | Record only. `pre-nodes-down` is the whole-cluster backup (expires 2026-12-16 ET) |
| velero | Backup | `velero-onemind-platform-manual-agent21` | Velero Backup record (manual) | Made by hand | No, a record, not config | Record only |

## Needs review first

1. `ClusterRoleBinding kubernetes-dashboard-admin`: cluster-admin for a dashboard ServiceAccount, made by hand on 2026-09-29. Do not re-apply. Delete it on any cluster you keep.
2. `SealedSecret offsite-copy-credentials`: differs from the copy on `main`; re-seal on the new cluster and decide which Git copy is right.
3. `CiliumClusterwideNetworkPolicy deny-imds-egress`: a good guard, but DigitalOcean-specific and labelled as DOKS-managed.
4. `ProxyGroup egress`: Tailscale is being replaced by Headscale (D-025); keep only if egress to the tailnet is still needed.
5. `ClusterRole secrets-unsealer` and the `sealed-secrets-service-proxier` RoleBinding: check who they grant to.
6. `Backup` records: not config. The CNPG `credential-check-20261009` and `post-pg17-20261108` are your only copies of those named points in time; the data is in the Spaces bucket, so copy the bucket before deleting it.
7. `nats-config`: redacted; the real NATS passwords are in the Helm `values.secret.yaml`, which is not in Git.

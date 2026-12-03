# Live standby state of omos-cloud (read from the 2026-12-03 export)

The cluster was put in standby (0 nodes, all pods Pending). The standby tool (PR #853, `ops/cluster-standby`, not on main) switched off Argo auto-sync and scaled workloads to 0, and recorded the old values in annotations on the live objects:

- `onemind.io/standby-syncpolicy` on the Application: the sync policy to put back.
- `onemind.io/standby-replicas` on the Deployment or StatefulSet: the replica count to put back.

None of this is in Git on `main`. Git still describes the "awake" cluster. This folder writes the standby state down so it survives deleting the cluster.

Also in this folder:

- `argo/application-app-of-apps.yaml`: the bootstrap app-of-apps, applied by hand with kubectl (it excludes itself from its own path). Saved as live, so it still carries the standby annotation. The awake form adds `automated: {prune: true, selfHeal: true}` to `syncPolicy` (the annotation holds exactly that).
- `argo/appproject-default.yaml`: the `default` AppProject (everything allowed). The `onemind-portal` role's token records (`jwtTokens`) were removed on purpose; re-issue the token if Backstage needs it.
- `restore-standby.sh`: a script that puts both back. Dry run by default.

Restoring on a new cluster is not only this script. Order that matters: sealing keys restored first, then storage classes, then Argo CD, then `app-of-apps`. See `docs/portability/REBUILD-FROM-ZERO.md`.


## Applications with auto-sync off: 47

36 carry the standby annotation (sync policy to restore). 11 have none: they are paused in Git too (`syncPolicy` has no `automated`), except `platform-argocd`, which is `automated` in Git on main and manual live (let the `app-of-apps` sync put it back).

| Application | Destination namespace | Sync policy to restore (from annotation) |
|---|---|---|
| app-of-apps | argocd | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| ecosystem-langfuse | langfuse | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| ecosystem-onemind-core | onemind-core | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}` |
| ecosystem-opencost | opencost | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| ecosystem-openfga | onemind-core | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| ecosystem-trivy-operator | trivy-system | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"30s","factor":2,"maxDuration":"3m"},"limit":3},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| edge-nack | nats | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| monitoring-kube-prometheus-stack | monitoring | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}` |
| monitoring-loki | monitoring | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| monitoring-otel-collector | monitoring | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}` |
| platform-agent-fabric | agent-fabric | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}` |
| platform-argocd | argocd | none recorded: follow Git |
| platform-backstage | backstage | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true","RespectIgnoreDifferences=true"]}` |
| platform-backups | ops | `{"automated":{"prune":false,"selfHeal":true}}` |
| platform-clickhouse-operator | kube-system | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=false","ServerSideApply=true"]}` |
| platform-cloudtak | cloudtak | none recorded: follow Git |
| platform-ecosystem-applications | argocd | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-ecosystem-foundation | argocd | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-ecosystem-resources | argocd | `{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}` |
| platform-fedhub | takserver | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-forgejo | forgejo | none recorded: follow Git |
| platform-gatus | gatus | none recorded: follow Git |
| platform-home-assistant | home-assistant | `{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}` |
| platform-karakeep | karakeep | `{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}` |
| platform-kube | kube | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-monitoring | monitoring | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-n8n | n8n | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-nats | nats | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-nats-streams | nats | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}` |
| platform-nats-tools | nats | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}` |
| platform-ntfy | ntfy | `{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}` |
| platform-observability | clickhouse | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-omos | feeds | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-omos-entity | feeds | none recorded: follow Git |
| platform-onetak | onetak | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-openremote | openremote | none recorded: follow Git |
| platform-policy | onemind-core | none recorded: follow Git |
| platform-redpanda-connect | feeds | `{"automated":{"prune":true,"selfHeal":true},"managedNamespaceMetadata":{"labels":{"app.kubernetes.io/part-of":"omos-platform","onemind.io/layer":"sense"}},"syncOptions":["CreateNamespace=true"]}` |
| platform-security | argocd | `{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}` |
| platform-stac | stac | none recorded: follow Git |
| platform-stac-validation | stac-validation | none recorded: follow Git |
| platform-takml | takml | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-takserver | takserver | `{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}` |
| platform-takserver-tak-client | takserver | none recorded: follow Git |
| platform-thingsboard | thingsboard | none recorded: follow Git |
| platform-vaultwarden | vaultwarden | `{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}` |
| platform-volume-backups | ops | `{"automated":{"prune":false,"selfHeal":true}}` |

## Workloads scaled to 0 for standby: 74 Deployments and 10 StatefulSets

Replica count to restore, from `onemind.io/standby-replicas`.

| Namespace | Kind | Name | Replicas to restore |
|---|---|---|---|
| agent-fabric | Deployment | agent-console | 1 |
| agent-fabric | Deployment | agent-tap | 1 |
| agent-fabric | Deployment | gate-outpost | 1 |
| backstage | Deployment | backstage | 1 |
| backstage | Deployment | portal-redirect | 1 |
| clickhouse | StatefulSet | chi-onemind-onemind-0-0 | 1 |
| cloudtak | Deployment | cloudtak-api | 1 |
| cloudtak | Deployment | cloudtak-events | 1 |
| cloudtak | Deployment | cloudtak-retention | 1 |
| cloudtak | Deployment | cloudtak-tiles | 1 |
| feeds | Deployment | feed-intel | 1 |
| feeds | Deployment | feed-satellites | 1 |
| feeds | Deployment | omos-tak-projector | 1 |
| feeds | Deployment | redpanda-connect | 1 |
| feeds | Deployment | redpanda-connect-grammar | 1 |
| feeds | Deployment | sink-clickhouse | 1 |
| forgejo | Deployment | forgejo | 1 |
| gatus | Deployment | gate-outpost | 1 |
| gatus | Deployment | gatus | 1 |
| headlamp | Deployment | gate-outpost | 1 |
| headlamp | Deployment | headlamp | 1 |
| home-assistant | Deployment | home-assistant | 1 |
| karakeep | Deployment | chrome | 1 |
| karakeep | Deployment | meilisearch | 1 |
| karakeep | Deployment | web | 1 |
| kube-system | Deployment | platform-clickhouse-operator | 1 |
| langfuse | Deployment | langfuse-redis | 1 |
| langfuse | Deployment | langfuse-web | 1 |
| langfuse | Deployment | langfuse-worker | 1 |
| monitoring | Deployment | loki-gateway | 1 |
| monitoring | Deployment | monitoring-grafana | 1 |
| monitoring | Deployment | monitoring-kube-prometheus-operator | 1 |
| monitoring | Deployment | monitoring-kube-state-metrics | 1 |
| monitoring | StatefulSet | alertmanager-monitoring-kube-prometheus-alertmanager | 1 |
| monitoring | StatefulSet | loki | 1 |
| monitoring | StatefulSet | prometheus-monitoring-kube-prometheus-prometheus | 1 |
| n8n | Deployment | n8n | 1 |
| nats | Deployment | nack | 1 |
| nats | Deployment | nats-leafz-exporter | 1 |
| nats | Deployment | nats-surveyor | 1 |
| nats | Deployment | nui | 1 |
| nats | Deployment | nui-auth | 1 |
| nats | StatefulSet | nats | 3 |
| ntfy | Deployment | ntfy | 1 |
| onemind-core | Deployment | onemind-core | 2 |
| onemind-core | Deployment | onemind-ingestion | 1 |
| onemind-core | Deployment | openfga | 1 |
| onetak | Deployment | nodeodm | 1 |
| onetak | Deployment | onetak-media | 1 |
| onetak | Deployment | tak-portal | 1 |
| onetak | Deployment | tile38 | 1 |
| onetak | Deployment | tileserver-gl | 1 |
| onetak | Deployment | webodm | 1 |
| onetak | Deployment | webodm-broker | 1 |
| onetak | Deployment | webodm-db | 1 |
| opencost | Deployment | gate-outpost | 1 |
| opencost | Deployment | opencost | 1 |
| openremote | Deployment | keycloak | 1 |
| openremote | Deployment | manager | 1 |
| openremote | Deployment | postgresql | 1 |
| openremote | Deployment | proxy | 1 |
| stac | Deployment | gate-outpost | 1 |
| stac | Deployment | stac-api | 1 |
| stac | Deployment | stac-api-writer | 1 |
| stac | Deployment | stac-browser | 1 |
| takml | Deployment | takml-server | 1 |
| takml | Deployment | takml-vision-worker | 1 |
| takserver | Deployment | fedhub | 1 |
| takserver | Deployment | mumble-bridge | 1 |
| takserver | Deployment | murmur | 1 |
| takserver | Deployment | tak-lb-proxy | 1 |
| takserver | Deployment | tak-nats-leaf | 1 |
| takserver | Deployment | takserver-api | 1 |
| takserver | Deployment | takserver-config | 1 |
| takserver | Deployment | takserver-messaging | 1 |
| takserver | Deployment | takserver-plugins | 1 |
| takserver | StatefulSet | fedhub-mongodb | 1 |
| takserver | StatefulSet | tak-ldap | 1 |
| takserver | StatefulSet | takserver-ignite | 1 |
| takserver | StatefulSet | takserver-nats | 1 |
| takserver | StatefulSet | takserver-postgresql | 1 |
| thingsboard | Deployment | thingsboard | 1 |
| trivy-system | Deployment | trivy-operator | 1 |
| vaultwarden | Deployment | vaultwarden | 1 |

### Also at 0 live, but 0 is correct in Git (not standby): 5

These have no standby annotation and Git itself says `replicas: 0` (parked on purpose). The script leaves them alone.

| Namespace | Kind | Name |
|---|---|---|
| argocd | Deployment | argocd-applicationset-controller |
| auth | StatefulSet | authentik-postgres |
| backstage | StatefulSet | backstage-postgres |
| takserver | Deployment | takserver-nats-box |
| tool-gateway | Deployment | execute-gate |

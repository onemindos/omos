#!/usr/bin/env bash
# Put omos-cloud back from standby: re-enable Argo auto-sync and restore replica counts.
# Source of the numbers: the table in live-state/README.md (read from the live cluster export on 2026-12-03).
# Those numbers equal the `onemind.io/standby-*` annotations the standby tool wrote on the live objects.
#
# SAFE BY DEFAULT: prints the commands and changes nothing. Add --apply to run them.
#   restore-standby.sh                   dry run, both steps
#   restore-standby.sh --apply           run both steps
#   restore-standby.sh --apps-only       only the Argo sync policies
#   restore-standby.sh --workloads-only  only the replica counts
#
# Order on a rebuilt cluster: sealing keys, storage classes, Argo CD, nodes up, THEN this.
# With auto-sync back on, Argo also sets replicas from Git by itself; the workload step is for
# workloads in apps that stay manual, and for a fast restore.
set -euo pipefail
APPLY=0; DO_APPS=1; DO_WL=1
for a in "$@"; do case "$a" in
  --apply) APPLY=1;; --apps-only) DO_WL=0;; --workloads-only) DO_APPS=0;;
  *) echo "unknown option $a" >&2; exit 2;; esac; done
run() { if [ "$APPLY" = 1 ]; then echo "+ $*"; "$@"; else echo "[dry-run] $*"; fi; }
ARGO_NS=argocd
set_policy() { # app, json policy
  run kubectl -n "$ARGO_NS" patch application "$1" --type merge -p "{\"spec\":{\"syncPolicy\":$2}}"
}
scale() { # namespace kind name replicas
  run kubectl -n "$1" scale "$2" "$3" --replicas="$4"
}

if [ "$DO_APPS" = 1 ]; then
  echo "== Argo sync policies (36 applications)"
  set_policy app-of-apps '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy ecosystem-langfuse '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy ecosystem-onemind-core '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}'
  set_policy ecosystem-opencost '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy ecosystem-openfga '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy ecosystem-trivy-operator '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"30s","factor":2,"maxDuration":"3m"},"limit":3},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy edge-nack '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy monitoring-kube-prometheus-stack '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}'
  set_policy monitoring-loki '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy monitoring-otel-collector '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["ServerSideApply=true","SkipDryRunOnMissingResource=true"]}'
  set_policy platform-agent-fabric '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}'
  set_policy platform-backstage '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true","RespectIgnoreDifferences=true"]}'
  set_policy platform-backups '{"automated":{"prune":false,"selfHeal":true}}'
  set_policy platform-clickhouse-operator '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=false","ServerSideApply=true"]}'
  set_policy platform-ecosystem-applications '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-ecosystem-foundation '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-ecosystem-resources '{"automated":{"prune":false,"selfHeal":true},"retry":{"backoff":{"duration":"15s","factor":2,"maxDuration":"3m"},"limit":10},"syncOptions":["CreateNamespace=true","ServerSideApply=true","SkipDryRunOnMissingResource=true","RespectIgnoreDifferences=true"]}'
  set_policy platform-fedhub '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-home-assistant '{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}'
  set_policy platform-karakeep '{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}'
  set_policy platform-kube '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-monitoring '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-n8n '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-nats '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-nats-streams '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}'
  set_policy platform-nats-tools '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}'
  set_policy platform-ntfy '{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}'
  set_policy platform-observability '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-omos '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-onetak '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-redpanda-connect '{"automated":{"prune":true,"selfHeal":true},"managedNamespaceMetadata":{"labels":{"app.kubernetes.io/part-of":"omos-platform","onemind.io/layer":"sense"}},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-security '{"automated":{"prune":false,"selfHeal":true},"syncOptions":["ServerSideApply=true"]}'
  set_policy platform-takml '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-takserver '{"automated":{"prune":true,"selfHeal":true},"syncOptions":["CreateNamespace=true"]}'
  set_policy platform-vaultwarden '{"automated":{"prune":true,"selfHeal":true},"retry":{"backoff":{"duration":"10s","factor":2,"maxDuration":"1m"},"limit":3},"syncOptions":["CreateNamespace=true","PruneLast=true"]}'
  set_policy platform-volume-backups '{"automated":{"prune":false,"selfHeal":true}}'
fi
if [ "$DO_WL" = 1 ]; then
  echo "== Workload replicas (74 Deployments, 10 StatefulSets)"
  scale agent-fabric deployment agent-console 1
  scale agent-fabric deployment agent-tap 1
  scale agent-fabric deployment gate-outpost 1
  scale backstage deployment backstage 1
  scale backstage deployment portal-redirect 1
  scale clickhouse statefulset chi-onemind-onemind-0-0 1
  scale cloudtak deployment cloudtak-api 1
  scale cloudtak deployment cloudtak-events 1
  scale cloudtak deployment cloudtak-retention 1
  scale cloudtak deployment cloudtak-tiles 1
  scale feeds deployment feed-intel 1
  scale feeds deployment feed-satellites 1
  scale feeds deployment omos-tak-projector 1
  scale feeds deployment redpanda-connect 1
  scale feeds deployment redpanda-connect-grammar 1
  scale feeds deployment sink-clickhouse 1
  scale forgejo deployment forgejo 1
  scale gatus deployment gate-outpost 1
  scale gatus deployment gatus 1
  scale headlamp deployment gate-outpost 1
  scale headlamp deployment headlamp 1
  scale home-assistant deployment home-assistant 1
  scale karakeep deployment chrome 1
  scale karakeep deployment meilisearch 1
  scale karakeep deployment web 1
  scale kube-system deployment platform-clickhouse-operator 1
  scale langfuse deployment langfuse-redis 1
  scale langfuse deployment langfuse-web 1
  scale langfuse deployment langfuse-worker 1
  scale monitoring deployment loki-gateway 1
  scale monitoring deployment monitoring-grafana 1
  scale monitoring deployment monitoring-kube-prometheus-operator 1
  scale monitoring deployment monitoring-kube-state-metrics 1
  scale monitoring statefulset alertmanager-monitoring-kube-prometheus-alertmanager 1
  scale monitoring statefulset loki 1
  scale monitoring statefulset prometheus-monitoring-kube-prometheus-prometheus 1
  scale n8n deployment n8n 1
  scale nats deployment nack 1
  scale nats deployment nats-leafz-exporter 1
  scale nats deployment nats-surveyor 1
  scale nats deployment nui 1
  scale nats deployment nui-auth 1
  scale nats statefulset nats 3
  scale ntfy deployment ntfy 1
  scale onemind-core deployment onemind-core 2
  scale onemind-core deployment onemind-ingestion 1
  scale onemind-core deployment openfga 1
  scale onetak deployment nodeodm 1
  scale onetak deployment onetak-media 1
  scale onetak deployment tak-portal 1
  scale onetak deployment tile38 1
  scale onetak deployment tileserver-gl 1
  scale onetak deployment webodm 1
  scale onetak deployment webodm-broker 1
  scale onetak deployment webodm-db 1
  scale opencost deployment gate-outpost 1
  scale opencost deployment opencost 1
  scale openremote deployment keycloak 1
  scale openremote deployment manager 1
  scale openremote deployment postgresql 1
  scale openremote deployment proxy 1
  scale stac deployment gate-outpost 1
  scale stac deployment stac-api 1
  scale stac deployment stac-api-writer 1
  scale stac deployment stac-browser 1
  scale takml deployment takml-server 1
  scale takml deployment takml-vision-worker 1
  scale takserver deployment fedhub 1
  scale takserver deployment mumble-bridge 1
  scale takserver deployment murmur 1
  scale takserver deployment tak-lb-proxy 1
  scale takserver deployment tak-nats-leaf 1
  scale takserver deployment takserver-api 1
  scale takserver deployment takserver-config 1
  scale takserver deployment takserver-messaging 1
  scale takserver deployment takserver-plugins 1
  scale takserver statefulset fedhub-mongodb 1
  scale takserver statefulset tak-ldap 1
  scale takserver statefulset takserver-ignite 1
  scale takserver statefulset takserver-nats 1
  scale takserver statefulset takserver-postgresql 1
  scale thingsboard deployment thingsboard 1
  scale trivy-system deployment trivy-operator 1
  scale vaultwarden deployment vaultwarden 1
fi
echo "all done"

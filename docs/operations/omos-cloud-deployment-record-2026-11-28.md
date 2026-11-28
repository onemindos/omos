# omos-cloud: read-only decommission inventory

Captured 2026-11-28T02:41:40-05:00, Kubernetes context `do-nyc3-omos-cloud`. Readiness is the pod Ready condition, not an end-to-end test. Provider-side resources and backup restore have not been verified. No changes made.


Git comparison base: `837aa112e57810c183d6dc6215f964a443f32666` (`onemindos/omos` remote `main` at review). This is a dated deployment record for internal retention, not a set of manifests, an application-data backup, or an inventory of objects removed before capture. Secret data, endpoint hostnames, and provider volume handles are excluded. Preserve the full private audit separately if those fields are needed.

## Query coverage (43)

| Resource | Objects |
| --- | --- |
| alertmanagers.monitoring.coreos.com | 1 |
| applications.argoproj.io | 65 |
| applicationsets.argoproj.io | 0 |
| backups.postgresql.cnpg.io | 56 |
| backups.velero.io | 32 |
| clickhouseinstallations.clickhouse.altinity.com | 1 |
| clickhousekeeperinstallations.clickhouse-keeper.altinity.com | 0 |
| clusters.postgresql.cnpg.io | 1 |
| connectors.tailscale.com | 0 |
| cronjobs.batch | 12 |
| daemonsets.apps | 9 |
| deployments.apps | 112 |
| endpointslices.discovery.k8s.io | 140 |
| gateways.gateway.networking.k8s.io | 0 |
| grpcroutes.gateway.networking.k8s.io | 0 |
| helm | 10 |
| httproutes.gateway.networking.k8s.io | 0 |
| ingresses.networking.k8s.io | 32 |
| jobs.batch | 59 |
| keyvalues.jetstream.nats.io | 26 |
| namespaces | 45 |
| objectstores.jetstream.nats.io | 0 |
| persistentvolumeclaims | 82 |
| persistentvolumes | 84 |
| pods | 68 |
| poolers.postgresql.cnpg.io | 0 |
| prometheusagents.monitoring.coreos.com | 0 |
| prometheuses.monitoring.coreos.com | 1 |
| proxygroups.tailscale.com | 2 |
| recorders.tailscale.com | 0 |
| replicasets.apps | 361 |
| replicationcontrollers | 0 |
| replicationdestinations.volsync.backube | 0 |
| replicationsources.volsync.backube | 27 |
| scheduledbackups.postgresql.cnpg.io | 1 |
| schedules.velero.io | 1 |
| services | 148 |
| statefulsets.apps | 24 |
| streams.jetstream.nats.io | 14 |
| thanosrulers.monitoring.coreos.com | 0 |
| tlsroutes.gateway.networking.k8s.io | 0 |
| volumesnapshotcontents.snapshot.storage.k8s.io | 24 |
| volumesnapshots.snapshot.storage.k8s.io | 24 |

## Namespaces (45)

| Namespace | Phase |
| --- | --- |
| agent-fabric | Active |
| argocd | Active |
| auth | Active |
| backstage | Active |
| cert-manager | Active |
| clickhouse | Active |
| cloudtak | Active |
| cnpg-system | Active |
| default | Active |
| falco | Active |
| feeds | Active |
| forgejo | Active |
| gatus | Active |
| github-runner | Active |
| headlamp | Active |
| hermes | Active |
| home-assistant | Active |
| ingress-nginx | Active |
| karakeep | Active |
| kube | Active |
| kube-node-lease | Active |
| kube-public | Active |
| kube-system | Active |
| kyverno | Active |
| langfuse | Active |
| monitoring | Active |
| n8n | Active |
| nats | Active |
| ntfy | Active |
| onemind-core | Active |
| onemind-data | Active |
| onetak | Active |
| opencost | Active |
| openremote | Active |
| ops | Active |
| stac | Active |
| stac-validation | Active |
| tailscale | Active |
| takml | Active |
| takserver | Active |
| thingsboard | Active |
| tool-gateway | Active |
| trivy-system | Active |
| vaultwarden | Active |
| velero | Active |

## All workload controllers (145)

| Namespace | Kind | Name | Status | Ready | Desired | Running | Images |
| --- | --- | --- | --- | --- | --- | --- | --- |
| agent-fabric | Deployment | agent-console | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/agent-web-ui@sha256:a38739f6edf7c98194aee33b9600863ae3998e804f46cb25666546a90f8ee1e7 |
| agent-fabric | Deployment | agent-tap | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/agenttap@sha256:e391204ada836cf66b3e2238c5e0f84b234e979eb9f891b5252da317b4e953c3 |
| agent-fabric | Deployment | gate-outpost | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| argocd | Deployment | argocd-applicationset-controller | scaled-zero | 0 | 0 | 0 | quay.io/argoproj/argocd:v3.4.4 |
| argocd | Deployment | argocd-notifications-controller | ready | 1 | 1 | 1 | quay.io/argoproj/argocd:v3.4.4 |
| argocd | Deployment | argocd-redis | ready | 1 | 1 | 1 | ecr-public.aws.com/docker/library/redis:8.2.3-alpine |
| argocd | Deployment | argocd-repo-server | ready | 1 | 1 | 1 | quay.io/argoproj/argocd:v3.4.4 |
| argocd | Deployment | argocd-server | ready | 1 | 1 | 1 | quay.io/argoproj/argocd:v3.4.4 |
| argocd | StatefulSet | argocd-application-controller | ready | 1 | 1 | 1 | quay.io/argoproj/argocd:v3.4.4 |
| auth | Deployment | authentik-redis | ready | 1 | 1 | 1 | redis:7-alpine |
| auth | Deployment | platform-auth-helm-authentik-server | ready | 2 | 2 | 2 | ghcr.io/goauthentik/server:2026.8.2 |
| auth | Deployment | platform-auth-helm-authentik-worker | ready | 1 | 1 | 1 | ghcr.io/goauthentik/server:2026.8.2 |
| auth | StatefulSet | authentik-postgres | scaled-zero | 0 | 0 | 0 | postgres:17-alpine |
| backstage | Deployment | backstage | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/onemind-portal@sha256:879f40afab8c7282b9ff5f87ad36c63c782f9cfa9e22302608981187d2bcce22 |
| backstage | Deployment | portal-redirect | scaled-zero | 0 | 0 | 0 | nginx:1.30.6-alpine@sha256:47928bf67eb62a1863cb08d9ecb52d3e704304ba614eaee17884204677702951 |
| backstage | StatefulSet | backstage-postgres | scaled-zero | 0 | 0 | 0 | postgres:17-alpine@sha256:742f40ea20b9ff2ff31db5458d127452988a2164df9e17441e191f3b72252193 |
| cert-manager | Deployment | cert-manager | ready | 1 | 1 | 1 | quay.io/jetstack/cert-manager-controller:v1.20.3 |
| cert-manager | Deployment | cert-manager-cainjector | ready | 1 | 1 | 1 | quay.io/jetstack/cert-manager-cainjector:v1.20.3 |
| cert-manager | Deployment | cert-manager-webhook | ready | 1 | 1 | 1 | quay.io/jetstack/cert-manager-webhook:v1.20.3 |
| clickhouse | StatefulSet | chi-onemind-onemind-0-0 | scaled-zero | 0 | 0 | 0 | clickhouse/clickhouse-server:26.8.36.3@sha256:d426d2f612e1e189c90f9a3f8dcd85a03c6851273833817a296bb327e63aa7a7 |
| cloudtak | Deployment | cloudtak-api | scaled-zero | 0 | 0 | 0 | ghcr.io/dfpc-coe/cloudtak-api:v13.113.0@sha256:51e404b4cfabafdbd4b8ac40397f7e964f2d59f85e324f84b3e5543d43e0776b |
| cloudtak | Deployment | cloudtak-events | scaled-zero | 0 | 0 | 0 | ghcr.io/dfpc-coe/cloudtak-events:v13.113.0@sha256:f9623e71f0542cac3a697d2c05eadbb24c7b245250d8ecb2c02a5eb45d779ca8 |
| cloudtak | Deployment | cloudtak-retention | scaled-zero | 0 | 0 | 0 | ghcr.io/dfpc-coe/cloudtak-retention:v13.113.0@sha256:343d96464bd4752927df74d74ad67ed4a46cea2f2096d8cc2ed94e2dad3988fd |
| cloudtak | Deployment | cloudtak-tiles | scaled-zero | 0 | 0 | 0 | ghcr.io/dfpc-coe/cloudtak-pmtiles:v13.113.0@sha256:b753cc8ee8b4f63a2964417827c10af4d45dd9d6cf6e8c44ee7df554d5445997 |
| cnpg-system | Deployment | barman-plugin-barman-cloud | ready | 1 | 1 | 1 | ghcr.io/cloudnative-pg/plugin-barman-cloud:v0.15.1 |
| cnpg-system | Deployment | cnpg-cloudnative-pg | ready | 1 | 1 | 1 | ghcr.io/cloudnative-pg/cloudnative-pg:1.30.1 |
| falco | DaemonSet | falco | ready | 1 | 1 | 1 | docker.io/falcosecurity/falco:0.45.0,docker.io/falcosecurity/falcoctl:0.14.2 |
| falco | Deployment | falco-falcosidekick | ready | 1 | 1 | 1 | docker.io/falcosecurity/falcosidekick:2.32.0 |
| feeds | Deployment | feed-intel | scaled-zero | 0 | 0 | 0 | python:3.12-alpine |
| feeds | Deployment | feed-satellites | scaled-zero | 0 | 0 | 0 | python:3.12-alpine |
| feeds | Deployment | omos-tak-projector | scaled-zero | 0 | 0 | 0 | python:3.12-alpine |
| feeds | Deployment | redpanda-connect | scaled-zero | 0 | 0 | 0 | redpandadata/connect@sha256:b462939a6d7c265df7d6584925a5070beabaf5bc84d35180219e247f438b64ac |
| feeds | Deployment | redpanda-connect-grammar | scaled-zero | 0 | 0 | 0 | redpandadata/connect@sha256:b462939a6d7c265df7d6584925a5070beabaf5bc84d35180219e247f438b64ac |
| feeds | Deployment | sink-clickhouse | scaled-zero | 0 | 0 | 0 | python:3.12-alpine |
| forgejo | Deployment | forgejo | scaled-zero | 0 | 0 | 0 | codeberg.org/forgejo/forgejo:15.0.11-rootless@sha256:3cd6bc2b74c87cbde0a0fd527c9665cb416f5a0540dee54fe5afb3fa2df9f40c |
| gatus | Deployment | gate-outpost | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| gatus | Deployment | gatus | scaled-zero | 0 | 0 | 0 | twinproduction/gatus:v5.37.0@sha256:094eb186e55235db367e90e9d56140e5897b7044c41de23cde4cc18e6da1242e |
| github-runner | Deployment | github-runner | ready | 1 | 1 | 1 | docker.io/myoung34/github-runner:2.338.2@sha256:7cc183492366138ace1c9c74296fd2c6240916d98178696c38bc78e6d5810ee8,docker.io/library/docker@sha256:d035bd30886e451b2727ef3cdb9af9a5c537a10d4bc5d18c08d0ffa597e46aeb |
| github-runner | Deployment | github-runner-hermes | ready | 1 | 1 | 1 | docker.io/myoung34/github-runner:2.338.2@sha256:7cc183492366138ace1c9c74296fd2c6240916d98178696c38bc78e6d5810ee8 |
| headlamp | Deployment | gate-outpost | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| headlamp | Deployment | headlamp | scaled-zero | 0 | 0 | 0 | ghcr.io/headlamp-k8s/headlamp@sha256:8a0ef97527544baa2b35825940ddf4db6e2d09c30cd5aa31fd269ff604cc8b75 |
| hermes | Deployment | onemind-hermes | ready | 1 | 1 | 1 | nousresearch/hermes-agent:v0.23.0@sha256:adb7890916de63245523492be8f68f9d2095fecbec4e2a6dab7960381f0fc002 |
| hermes | Deployment | onemind-mcp | ready | 1 | 1 | 1 | ghcr.io/onemindos/onemind-mcp@sha256:aa455196cf03aab0f6cc478cede40c2bed78192cee85e381bff6d1bdb12cc66b |
| home-assistant | Deployment | home-assistant | scaled-zero | 0 | 0 | 0 | ghcr.io/home-assistant/home-assistant:2026.11.0@sha256:c6c1ca9931036bf3a2c4cc088d8db25dfea3b33935a5ecc83c40349462e2f69e |
| ingress-nginx | Deployment | ingress-nginx-controller | ready | 2 | 2 | 2 | registry.k8s.io/ingress-nginx/controller:v1.15.1@sha256:594ceea76b01c592858f803f9ff4d2cb40542cae2060410b2c95f75907d659e1 |
| karakeep | Deployment | chrome | scaled-zero | 0 | 0 | 0 | ghcr.io/karakeep-app/karakeep-chrome:154.0.8037.57-r1@sha256:c51a8c8e6c3c1040a50fa0ecfd0b2fc298401b4229262636552458151f6f18fa |
| karakeep | Deployment | meilisearch | scaled-zero | 0 | 0 | 0 | getmeili/meilisearch:v1.41.0@sha256:860fa4baed04ae1c235de870edab0c8006227546dea1bbb6411fbfc5e27cf1db |
| karakeep | Deployment | web | scaled-zero | 0 | 0 | 0 | ghcr.io/karakeep-app/karakeep:0.34.1@sha256:69ae5315c618b7c14c1af3e34c6e211acdb231793af424ecd1cab0b70691d987 |
| kube-system | DaemonSet | cilium | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/node-readiness-reporter:v0.4.1,ghcr.io/digitalocean-packages/cilium:v1.19.10 |
| kube-system | DaemonSet | csi-do-node | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/sig-storage/csi-node-driver-registrar:v2.16.0,ghcr.io/digitalocean-packages/do-csi-plugin:v4.22.0 |
| kube-system | DaemonSet | do-node-agent | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/do-agent:3.18.16 |
| kube-system | DaemonSet | do-node-agent-amd-device-metrics-exporter | zero-desired-scheduled | 0 | 0 | 0 | ghcr.io/digitalocean-packages/gpu-node-readiness-condition-reporter:8fed52f506596bb56f53a602ab31789843a10846,ghcr.io/digitalocean-packages/amd-gpu-device-metrics-exporter:v1.5.2,ghcr.io/digitalocean-packages/do-agent:3.18.16 |
| kube-system | DaemonSet | do-node-agent-nvidia-dcgm-exporter | zero-desired-scheduled | 0 | 0 | 0 | ghcr.io/digitalocean-packages/gpu-node-readiness-condition-reporter:8fed52f506596bb56f53a602ab31789843a10846,ghcr.io/digitalocean-packages/nvidia-dcgm-exporter:4.5.3-4.8.2-distroless,ghcr.io/digitalocean-packages/do-agent:3.18.16 |
| kube-system | DaemonSet | doks-telemetry-config-reloader | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/busybox:1.36 |
| kube-system | Deployment | coredns | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/coredns/coredns:1.14.2 |
| kube-system | Deployment | gate-outpost | ready | 1 | 1 | 1 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| kube-system | Deployment | hubble-relay | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/hubble-relay:v1.19.10 |
| kube-system | Deployment | hubble-ui | ready | 1 | 1 | 1 | ghcr.io/digitalocean-packages/hubble-ui:v0.13.2,ghcr.io/digitalocean-packages/hubble-ui-backend:v0.13.2 |
| kube-system | Deployment | konnectivity-agent | ready | 2 | 2 | 2 | ghcr.io/digitalocean-packages/kas-network-proxy/proxy-agent:v0.36.0 |
| kube-system | Deployment | metrics-server | ready | 1 | 1 | 1 | registry.k8s.io/metrics-server/metrics-server:v0.8.1 |
| kube-system | Deployment | platform-clickhouse-operator | scaled-zero | 0 | 0 | 0 | altinity/clickhouse-operator:0.27.3,altinity/metrics-exporter:0.27.3 |
| kube-system | Deployment | sealed-secrets-controller | ready | 1 | 1 | 1 | docker.io/bitnami/sealed-secrets-controller:0.38.4 |
| kyverno | Deployment | kyverno-admission-controller | ready | 1 | 1 | 1 | reg.kyverno.io/kyverno/kyverno:v1.19.1 |
| kyverno | Deployment | kyverno-background-controller | ready | 1 | 1 | 1 | reg.kyverno.io/kyverno/background-controller:v1.19.1 |
| kyverno | Deployment | kyverno-cleanup-controller | ready | 1 | 1 | 1 | reg.kyverno.io/kyverno/cleanup-controller:v1.19.1 |
| kyverno | Deployment | kyverno-reports-controller | ready | 1 | 1 | 1 | reg.kyverno.io/kyverno/reports-controller:v1.19.1 |
| langfuse | Deployment | langfuse-redis | scaled-zero | 0 | 0 | 0 | docker.io/valkey/valkey:8.0@sha256:04b9002ae24bbe66687fb025052ed9bcebb54f8da3937338eb718d98d362887f |
| langfuse | Deployment | langfuse-web | scaled-zero | 0 | 0 | 0 | docker.langfuse.com/langfuse/langfuse:4.75.0@sha256:23378ae8cdf1d92b647d68b81c0d0cea3632b43e9fbcbe9b765420af9c9c8662 |
| langfuse | Deployment | langfuse-worker | scaled-zero | 0 | 0 | 0 | docker.langfuse.com/langfuse/langfuse-worker:4.75.0@sha256:5fd09700a8af5328f3ef004ca8ce5602f6e799aba13da5054d9b18ba1724533e |
| monitoring | DaemonSet | monitoring-prometheus-node-exporter | ready | 1 | 1 | 1 | quay.io/prometheus/node-exporter:v1.12.1-distroless |
| monitoring | DaemonSet | otel-collector-opentelemetry-collector-agent | ready | 1 | 1 | 1 | otel/opentelemetry-collector-contrib:0.156.0 |
| monitoring | Deployment | loki-gateway | scaled-zero | 0 | 0 | 0 | docker.io/nginxinc/nginx-unprivileged:1.29-alpine |
| monitoring | Deployment | monitoring-grafana | scaled-zero | 0 | 0 | 0 | quay.io/kiwigrid/k8s-sidecar:2.8.1,quay.io/kiwigrid/k8s-sidecar:2.8.1,docker.io/grafana/grafana:13.1.0 |
| monitoring | Deployment | monitoring-kube-prometheus-operator | scaled-zero | 0 | 0 | 0 | quay.io/prometheus-operator/prometheus-operator:v0.92.1 |
| monitoring | Deployment | monitoring-kube-state-metrics | scaled-zero | 0 | 0 | 0 | registry.k8s.io/kube-state-metrics/kube-state-metrics:v2.19.1 |
| monitoring | StatefulSet | alertmanager-monitoring-kube-prometheus-alertmanager | scaled-zero | 0 | 0 | 0 | quay.io/prometheus/alertmanager:v0.33.1,quay.io/prometheus-operator/prometheus-config-reloader:v0.92.1 |
| monitoring | StatefulSet | loki | scaled-zero | 0 | 0 | 0 | docker.io/grafana/loki:3.6.7,docker.io/kiwigrid/k8s-sidecar:2.5.0 |
| monitoring | StatefulSet | prometheus-monitoring-kube-prometheus-prometheus | scaled-zero | 0 | 0 | 0 | quay.io/prometheus/prometheus:v3.13.1-distroless,quay.io/prometheus-operator/prometheus-config-reloader:v0.92.1 |
| n8n | Deployment | n8n | scaled-zero | 0 | 0 | 0 | n8nio/n8n:2.42.4@sha256:9c0862a08090c79122069e23131d27529c250b92e90c9d51a6ec406fe1527c4e,n8nio/runners:2.42.4-distroless@sha256:d56b2207970449567fe594f542642574f560a7c0a247877abceb1fb2721daaca |
| nats | Deployment | nack | scaled-zero | 0 | 0 | 0 | natsio/jetstream-controller:0.23.0 |
| nats | Deployment | nats-leafz-exporter | scaled-zero | 0 | 0 | 0 | natsio/prometheus-nats-exporter:0.20.3@sha256:4b8ddc1c86fec360b5cd3d5e1fbc6fb52bdafd5805bba3901cc52926538af255 |
| nats | Deployment | nats-surveyor | scaled-zero | 0 | 0 | 0 | natsio/nats-surveyor@sha256:7d0ca8d7ec52645b8366aa601762aa64d9690444584eb7311c9c4922216f7e2b |
| nats | Deployment | nui | scaled-zero | 0 | 0 | 0 | ghcr.io/nats-nui/nui@sha256:879b64b2f2fa4c3298681ed0bebfbcfd80cae281ff787a10c404bbd62160d18a |
| nats | Deployment | nui-auth | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| nats | StatefulSet | nats | scaled-zero | 0 | 0 | 0 | nats:2.14.2-alpine@sha256:952d157e28d5394a211229bd57a7b37ff9f184e58e2c8486a08fa909fd254e32,natsio/nats-server-config-reloader:0.23.0 |
| ntfy | Deployment | ntfy | scaled-zero | 0 | 0 | 0 | binwiederhier/ntfy:v2.37.2@sha256:1875ddcf815c8a3c981d6d78c67a93452d0abba79b1ab9520b1f5f5238902bd7 |
| onemind-core | Deployment | onemind-core | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/onemind-core@sha256:b498e746f886bbda55a4b505534058574b4769a14ea7cc7e374b2f53484c65fa |
| onemind-core | Deployment | onemind-ingestion | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/onemind-core@sha256:b498e746f886bbda55a4b505534058574b4769a14ea7cc7e374b2f53484c65fa |
| onemind-core | Deployment | openfga | scaled-zero | 0 | 0 | 0 | openfga/openfga:v1.22.0 |
| onetak | Deployment | nodeodm | scaled-zero | 0 | 0 | 0 | opendronemap/nodeodm:3.6.2@sha256:fcd99eb23d8db194a7d1dc95f029f518283b3d6be32dd64422395f4e7af56720 |
| onetak | Deployment | onetak-media | scaled-zero | 0 | 0 | 0 | bluenviron/mediamtx:1-ffmpeg |
| onetak | Deployment | tak-portal | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/tak-portal@sha256:eaa1472927823165df82c715c9cd77da36c5d503f75c4172d1215c679fe27f6b |
| onetak | Deployment | tile38 | scaled-zero | 0 | 0 | 0 | tile38/tile38@sha256:5b61c6f3b32e508bf447b61b53320b3e524a6d9679782730fd8c930451b53e36 |
| onetak | Deployment | tileserver-gl | scaled-zero | 0 | 0 | 0 | maptiler/tileserver-gl@sha256:24d0364e1d40da0ae3fb3269f617c26e36a883ad4b7454e5c4064a8795bfc807 |
| onetak | Deployment | webodm | scaled-zero | 0 | 0 | 0 | webodm/webodm_webapp@sha256:875cf97ee3278d9dfc517feba862ebe83aae1ccf76c398de96e993402f181659,webodm/webodm_webapp@sha256:875cf97ee3278d9dfc517feba862ebe83aae1ccf76c398de96e993402f181659 |
| onetak | Deployment | webodm-broker | scaled-zero | 0 | 0 | 0 | redis:7.0.10 |
| onetak | Deployment | webodm-db | scaled-zero | 0 | 0 | 0 | webodm/webodm_db@sha256:03f18ec0089325ec2b8975ba1781277bcdc212b6d86c9de33f6409d313e90430 |
| opencost | Deployment | gate-outpost | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| opencost | Deployment | opencost | scaled-zero | 0 | 0 | 0 | ghcr.io/opencost/opencost:1.121.3@sha256:4cdd173253e5abba048dfe2cfa968707a5b59d774157d5356940d0d923a6c281,ghcr.io/opencost/opencost-ui:1.121.3@sha256:99ee2db766a074fcbc321bbddfae1851c159339f463a3c32a9ba87727576a3ed |
| openremote | Deployment | keycloak | scaled-zero | 0 | 0 | 0 | openremote/keycloak@sha256:5e5ee2899c56c941f3531818e71ea1dbcc70b4761cc32306e550bbc21af56e27 |
| openremote | Deployment | manager | scaled-zero | 0 | 0 | 0 | openremote/manager@sha256:8c4778d832ae8fbf3be6103db79316867c0b2960f0ada583d4ddd4df23ed1924 |
| openremote | Deployment | postgresql | scaled-zero | 0 | 0 | 0 | openremote/postgresql@sha256:1622df4e31a0492e40d44920592264e2400adf7295fa68c6a63135a5ce7ffaf7 |
| openremote | Deployment | proxy | scaled-zero | 0 | 0 | 0 | nginx:1.30.6-alpine@sha256:47928bf67eb62a1863cb08d9ecb52d3e704304ba614eaee17884204677702951 |
| ops | Deployment | platform-volsync | ready | 1 | 1 | 1 | quay.io/backube/volsync@sha256:0d03a6aad57569eba2c0eaa0848cf4a908d9744b372ff2224bb291a320f36d76 |
| stac | Deployment | gate-outpost | scaled-zero | 0 | 0 | 0 | ghcr.io/goauthentik/proxy:2026.8.2@sha256:b76e672ad76cbdb30705f242422bec47df903fe9568fac207ba23e9d8713c59e |
| stac | Deployment | stac-api | scaled-zero | 0 | 0 | 0 | ghcr.io/stac-utils/stac-fastapi-pgstac:7.1.0@sha256:8d546f480e46e6dff8d94ee697aabf306bb0870fba5c1cde33449fe3ffbbb9c1 |
| stac | Deployment | stac-api-writer | scaled-zero | 0 | 0 | 0 | ghcr.io/stac-utils/stac-fastapi-pgstac:7.1.0@sha256:8d546f480e46e6dff8d94ee697aabf306bb0870fba5c1cde33449fe3ffbbb9c1 |
| stac | Deployment | stac-browser | scaled-zero | 0 | 0 | 0 | ghcr.io/radiantearth/stac-browser:5.1.0@sha256:e6d92b6ba593201b558219d0591fc83820b7f86a316d3fe565a27ad996fc7f63 |
| tailscale | Deployment | operator | ready | 1 | 1 | 1 | tailscale/k8s-operator:v1.98.4 |
| tailscale | StatefulSet | egress | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ingress | ready | 2 | 2 | 2 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-argocd-slkzh | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-fedhub-tailnet-gzz6j | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-omos-dell-zeus-f7vnz | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-omos-ha-edge-rlv6k | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-omos-mbp-hgq9w | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-omos-nats-fs6r4 | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-omos-s24-44l4v | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-onemind-auth-4w5hk | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| tailscale | StatefulSet | ts-tak-tailnet-jtgn4 | ready | 1 | 1 | 1 | tailscale/tailscale:v1.98.4 |
| takml | Deployment | takml-server | scaled-zero | 0 | 0 | 0 | eclipse-temurin:21-jre-jammy@sha256:affcab5356e1270ac35d2361ee83135af2f03e8d580eca78a6d5d6fdbf048db0 |
| takml | Deployment | takml-vision-worker | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takml-vision@sha256:0aa83e2148ab0553c92b578d7b422f84726a76170d91eb146bbacdd03d1cfa0b |
| takserver | Deployment | fedhub | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/fedhub:5.8 |
| takserver | Deployment | mumble-bridge | scaled-zero | 0 | 0 | 0 | python:3.11-slim |
| takserver | Deployment | murmur | scaled-zero | 0 | 0 | 0 | mumblevoip/mumble-server:v1.5.915@sha256:018ad3515932e513d8fdc970df918373a2664c4da32b09a89a4aaee28eb7507a |
| takserver | Deployment | tak-lb-proxy | scaled-zero | 0 | 0 | 0 | nginx:1.27-alpine |
| takserver | Deployment | tak-nats-leaf | scaled-zero | 0 | 0 | 0 | nats:2.10-alpine |
| takserver | Deployment | takserver-api | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takserver-base:api-5.8-onemind |
| takserver | Deployment | takserver-config | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takserver-base:config-5.8-onemind |
| takserver | Deployment | takserver-messaging | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takserver-base@sha256:b4f5d8c522bb9620e87de444b32fc0824d4b6c0d58622138f1730bbff046ba77 |
| takserver | Deployment | takserver-nats-box | scaled-zero | 0 | 0 | 0 | natsio/nats-box:0.13.8 |
| takserver | Deployment | takserver-plugins | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takserver-base@sha256:f4824fba65a23efa9ebf946040509591b90823ab2b118b1e272c6cf55337d694 |
| takserver | StatefulSet | fedhub-mongodb | scaled-zero | 0 | 0 | 0 | mongo:6.0 |
| takserver | StatefulSet | tak-ldap | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/tak-ldap:5.8 |
| takserver | StatefulSet | takserver-ignite | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/takserver-base:ignite-5.8-onemind |
| takserver | StatefulSet | takserver-nats | scaled-zero | 0 | 0 | 0 | nats:2.9.21-alpine,natsio/nats-server-config-reloader:0.11.0 |
| takserver | StatefulSet | takserver-postgresql | scaled-zero | 0 | 0 | 0 | docker.io/postgis/postgis:15-3.4 |
| thingsboard | Deployment | thingsboard | scaled-zero | 0 | 0 | 0 | thingsboard/tb-node:4.3.1.8@sha256:5e2c180f3c48a9f4efd3e19d2f03c41b510ff1a935f25083657e0cf046a94872 |
| tool-gateway | Deployment | agentgateway | ready | 1 | 1 | 1 | cr.agentgateway.dev/agentgateway:v1.7.0@sha256:60216aafb03d37f94e952ff3d51d2f630a65b10ecaebdc0a864882f92610c45b |
| tool-gateway | Deployment | execute-gate | scaled-zero | 0 | 0 | 0 | ghcr.io/onemindos/execute-gate:sha-203f3af616c837e8b66ed71319c3186091937e91@sha256:4bce9bbbdad4bf5cedcc126c2e99567e7a9bf818f1d092b3355b31f58bd23c72 |
| tool-gateway | Deployment | mcp-clickhouse | running-not-ready | 0 | 1 | 1 | ghcr.io/clickhouse/mcp-clickhouse:0.7.0@sha256:4102cb2db1431646b692fe281ac2925291df4a843d2954e9ac980677c9585c31 |
| tool-gateway | Deployment | mcp-kubernetes | ready | 1 | 1 | 1 | ghcr.io/containers/kubernetes-mcp-server:v0.1.1@sha256:d616331a99184d42f7471eac5ae257192e7065bb684ad115cc95c2e76cfbc2d1 |
| trivy-system | Deployment | trivy-operator | scaled-zero | 0 | 0 | 0 | mirror.gcr.io/aquasec/trivy-operator:0.35.0@sha256:4cdb11af98ff409cfa7af980098203a841a5fe957cc6a0bbb0df7668065eb5fa |
| vaultwarden | Deployment | vaultwarden | scaled-zero | 0 | 0 | 0 | vaultwarden/server:1.37.4@sha256:efb3cde962015fcc036b2ea625242248611943b27212ebf4392841fb30fad055 |
| velero | Deployment | velero | ready | 1 | 1 | 1 | docker.io/velero/velero:v1.18.2 |

## All pods (68)

| Namespace | Name | Owner kind | Owner name | Phase | Ready | Not-ready container reasons |
| --- | --- | --- | --- | --- | --- | --- |
| argocd | argocd-application-controller-0 | StatefulSet | argocd-application-controller | Running | True |  |
| argocd | argocd-notifications-controller-75c6b87b9-8tbgg | Deployment | argocd-notifications-controller | Running | True |  |
| argocd | argocd-redis-74d78fbb8b-ls27v | Deployment | argocd-redis | Running | True |  |
| argocd | argocd-repo-server-8585d5545f-4sxhb | Deployment | argocd-repo-server | Running | True |  |
| argocd | argocd-server-5f99bb8b64-rfdwc | Deployment | argocd-server | Running | True |  |
| auth | authentik-redis-bbbdc85d4-gk4bw | Deployment | authentik-redis | Running | True |  |
| auth | platform-auth-helm-authentik-server-68c55b645f-7r6d5 | Deployment | platform-auth-helm-authentik-server | Running | True |  |
| auth | platform-auth-helm-authentik-server-68c55b645f-mptw4 | Deployment | platform-auth-helm-authentik-server | Running | True |  |
| auth | platform-auth-helm-authentik-worker-964b78bc7-str98 | Deployment | platform-auth-helm-authentik-worker | Running | True |  |
| cert-manager | cert-manager-c569f7ff8-fglmh | Deployment | cert-manager | Running | True |  |
| cert-manager | cert-manager-cainjector-6f7bc9db4b-74jhb | Deployment | cert-manager-cainjector | Running | True |  |
| cert-manager | cert-manager-webhook-6f56864dcf-d2swq | Deployment | cert-manager-webhook | Running | True |  |
| cnpg-system | barman-plugin-barman-cloud-567684944b-9d6rx | Deployment | barman-plugin-barman-cloud | Running | True |  |
| cnpg-system | cnpg-cloudnative-pg-864bf4c878-vcmgp | Deployment | cnpg-cloudnative-pg | Running | True |  |
| falco | falco-7brb9 | DaemonSet | falco | Running | True |  |
| falco | falco-falcosidekick-76ff995567-gxd8l | Deployment | falco-falcosidekick | Running | True |  |
| github-runner | github-runner-5f5c5d6bfb-b2hcc | Deployment | github-runner | Running | True |  |
| github-runner | github-runner-hermes-6b87bb5cf9-gkj9t | Deployment | github-runner-hermes | Running | True |  |
| hermes | onemind-hermes-56b8b9f69c-kzccg | Deployment | onemind-hermes | Running | True |  |
| hermes | onemind-mcp-6fc774df5d-4h5xc | Deployment | onemind-mcp | Running | True |  |
| ingress-nginx | ingress-nginx-controller-6f7695765f-kcpw9 | Deployment | ingress-nginx-controller | Running | True |  |
| ingress-nginx | ingress-nginx-controller-6f7695765f-mxkrx | Deployment | ingress-nginx-controller | Running | True |  |
| kube-system | cilium-5r2j5 | DaemonSet | cilium | Running | True |  |
| kube-system | coredns-7866948dd7-8fxck | Deployment | coredns | Running | True |  |
| kube-system | csi-do-node-98gdm | DaemonSet | csi-do-node | Running | True |  |
| kube-system | do-node-agent-2bwzf | DaemonSet | do-node-agent | Running | True |  |
| kube-system | doks-telemetry-config-reloader-ftr4r | DaemonSet | doks-telemetry-config-reloader | Running | True |  |
| kube-system | gate-outpost-66b55d5b46-nwbnf | Deployment | gate-outpost | Running | True |  |
| kube-system | hubble-relay-7448f89675-7g9ht | Deployment | hubble-relay | Running | True |  |
| kube-system | hubble-ui-5bb8b9bd74-272nj | Deployment | hubble-ui | Running | True |  |
| kube-system | konnectivity-agent-779559946f-blqbz | Deployment | konnectivity-agent | Running | True |  |
| kube-system | konnectivity-agent-779559946f-prh86 | Deployment | konnectivity-agent | Running | True |  |
| kube-system | metrics-server-854876699d-xckmj | Deployment | metrics-server | Running | True |  |
| kube-system | sealed-secrets-controller-5d5bb4dfc8-bxwxg | Deployment | sealed-secrets-controller | Running | True |  |
| kyverno | kyverno-admission-controller-6dff585c5-jpwlt | Deployment | kyverno-admission-controller | Running | True |  |
| kyverno | kyverno-background-controller-8cc77dc65-x85z6 | Deployment | kyverno-background-controller | Running | True |  |
| kyverno | kyverno-cleanup-controller-7cfcf7764f-tt29s | Deployment | kyverno-cleanup-controller | Running | True |  |
| kyverno | kyverno-reports-controller-f98b78d57-zpvmr | Deployment | kyverno-reports-controller | Running | True |  |
| monitoring | monitoring-prometheus-node-exporter-8fkzl | DaemonSet | monitoring-prometheus-node-exporter | Running | True |  |
| monitoring | otel-collector-opentelemetry-collector-agent-9zjnp | DaemonSet | otel-collector-opentelemetry-collector-agent | Running | True |  |
| onemind-data | onemind-data-1 | Cluster | onemind-data | Running | True |  |
| onemind-data | onemind-data-2 | Cluster | onemind-data | Running | True |  |
| onemind-data | onemind-data-3 | Cluster | onemind-data | Running | True |  |
| ops | backup-cluster-recovery-29927760-576qb | Job | backup-cluster-recovery-29927760 | Succeeded | False | backup:Completed |
| ops | backup-cluster-recovery-29929200-4mdv7 | Job | backup-cluster-recovery-29929200 | Succeeded | False | backup:Completed |
| ops | backup-cluster-recovery-29930640-ghh9l | Job | backup-cluster-recovery-29930640 | Succeeded | False | backup:Completed |
| ops | backup-offsite-copy-29929980-kfjx4 | Job | backup-offsite-copy-29929980 | Succeeded | False | rclone:Completed |
| ops | health-keeper-29930850-gfs8r | Job | health-keeper-29930850 | Succeeded | False | health-keeper:Completed |
| ops | health-keeper-29930855-qxsxc | Job | health-keeper-29930855 | Succeeded | False | health-keeper:Completed |
| ops | health-keeper-29930860-cpfmm | Job | health-keeper-29930860 | Succeeded | False | health-keeper:Completed |
| ops | platform-volsync-5f646bbcbb-mzl2b | Deployment | platform-volsync | Running | True |  |
| tailscale | egress-0 | StatefulSet | egress | Running | True |  |
| tailscale | ingress-0 | StatefulSet | ingress | Running | True |  |
| tailscale | ingress-1 | StatefulSet | ingress | Running | True |  |
| tailscale | operator-579d476dd5-rxn6p | Deployment | operator | Running | True |  |
| tailscale | ts-argocd-slkzh-0 | StatefulSet | ts-argocd-slkzh | Running | True |  |
| tailscale | ts-fedhub-tailnet-gzz6j-0 | StatefulSet | ts-fedhub-tailnet-gzz6j | Running | True |  |
| tailscale | ts-omos-dell-zeus-f7vnz-0 | StatefulSet | ts-omos-dell-zeus-f7vnz | Running | True |  |
| tailscale | ts-omos-ha-edge-rlv6k-0 | StatefulSet | ts-omos-ha-edge-rlv6k | Running | True |  |
| tailscale | ts-omos-mbp-hgq9w-0 | StatefulSet | ts-omos-mbp-hgq9w | Running | True |  |
| tailscale | ts-omos-nats-fs6r4-0 | StatefulSet | ts-omos-nats-fs6r4 | Running | True |  |
| tailscale | ts-omos-s24-44l4v-0 | StatefulSet | ts-omos-s24-44l4v | Running | True |  |
| tailscale | ts-onemind-auth-4w5hk-0 | StatefulSet | ts-onemind-auth-4w5hk | Running | True |  |
| tailscale | ts-tak-tailnet-jtgn4-0 | StatefulSet | ts-tak-tailnet-jtgn4 | Running | True |  |
| tool-gateway | agentgateway-94bff88b4-dp8s4 | Deployment | agentgateway | Running | True |  |
| tool-gateway | mcp-clickhouse-59c6785785-57f79 | Deployment | mcp-clickhouse | Running | False | mcp-clickhouse:CrashLoopBackOff |
| tool-gateway | mcp-kubernetes-85594848db-7t7sm | Deployment | mcp-kubernetes | Running | True |  |
| velero | velero-7d6bc65b89-7d6qv | Deployment | velero | Running | True |  |

## CronJobs (12)

| Namespace | Name | Suspended | Schedule | Time zone | Last scheduled | Last successful |
| --- | --- | --- | --- | --- | --- | --- |
| clickhouse | backup-clickhouse | True | 0 3 * * * | controller default | 2026-11-16T03:00:00Z | 2026-11-16T03:00:19Z |
| clickhouse | prune-clickhouse-backups | True | 30 4 * * * | controller default | 2026-11-16T04:30:00Z | 2026-11-16T04:30:06Z |
| forgejo | forgejo-coordinated-backup | True | 20 15 * * * | Etc/UTC | 2026-11-16T15:20:00Z | 2026-11-16T15:20:37Z |
| monitoring | backup-grafana-sqlite | True | 25 4 * * * | Etc/UTC | 2026-11-16T04:25:00Z | 2026-11-16T04:25:06Z |
| nats | backup-nats-streams | True | 30 3 * * * | Etc/UTC | 2026-11-16T03:30:00Z | 2026-11-16T03:30:39Z |
| ops | backup-cluster-recovery | False | 0 4 * * * | Etc/UTC | 2026-11-28T04:00:00Z | 2026-11-28T04:00:08Z |
| ops | backup-offsite-copy | False | 0 17 * * * | Etc/UTC | 2026-11-27T17:00:00Z | 2026-11-27T17:05:28Z |
| ops | health-keeper | False | */5 * * * * | controller default | 2026-11-28T07:40:00Z | 2026-11-28T07:40:08Z |
| stac | webodm-stac-sync | True | */10 * * * * | controller default | 2026-11-16T21:10:00Z | 2026-11-16T21:10:04Z |
| takserver | backup-takserver-postgres | True | 0 2 * * * | Etc/UTC | 2026-11-16T02:00:00Z | 2026-11-16T02:00:39Z |
| takserver | cot-retention | True | 0 1-23/4 * * * | Etc/UTC | 2026-11-16T21:00:00Z | 2026-11-16T21:00:06Z |
| vaultwarden | vaultwarden-sqlite-backup | True | 20 13 * * * | Etc/UTC | 2026-11-16T13:20:00Z | 2026-11-16T13:20:04Z |

## Jobs (59)

| Namespace | Name | Owner | Active | Succeeded | Failed |
| --- | --- | --- | --- | --- | --- |
| clickhouse | backup-clickhouse-29910420 | CronJob/backup-clickhouse | 0 | 1 | 0 |
| clickhouse | backup-clickhouse-29911860 | CronJob/backup-clickhouse | 0 | 1 | 0 |
| clickhouse | backup-clickhouse-29913300 | CronJob/backup-clickhouse | 0 | 1 | 0 |
| clickhouse | prune-clickhouse-backups-29910510 | CronJob/prune-clickhouse-backups | 0 | 1 | 0 |
| clickhouse | prune-clickhouse-backups-29911950 | CronJob/prune-clickhouse-backups | 0 | 1 | 0 |
| clickhouse | prune-clickhouse-backups-29913390 | CronJob/prune-clickhouse-backups | 0 | 1 | 0 |
| clickhouse | volsync-src-volume-ab4fbd87295d | ReplicationSource/volume-ab4fbd87295d | 0 | 0 | 0 |
| forgejo | forgejo-coordinated-backup-29914040 | CronJob/forgejo-coordinated-backup | 0 | 1 | 0 |
| home-assistant | volsync-src-home-assistant-config | ReplicationSource/home-assistant-config | 0 | 0 | 0 |
| karakeep | volsync-src-karakeep-data | ReplicationSource/karakeep-data | 0 | 0 | 0 |
| karakeep | volsync-src-karakeep-meilisearch | ReplicationSource/karakeep-meilisearch | 0 | 0 | 0 |
| kyverno | kyverno-migrate-resources |  | 0 | 1 | 0 |
| monitoring | backup-grafana-sqlite-29910505 | CronJob/backup-grafana-sqlite | 0 | 1 | 0 |
| monitoring | backup-grafana-sqlite-29911945 | CronJob/backup-grafana-sqlite | 0 | 1 | 0 |
| monitoring | backup-grafana-sqlite-29913385 | CronJob/backup-grafana-sqlite | 0 | 1 | 0 |
| monitoring | grafana-state-seed-20261020 |  | 0 | 1 | 0 |
| monitoring | grafana-state-verify-20261020 |  | 0 | 1 | 0 |
| n8n | volsync-src-volume-b98c04b6228d | ReplicationSource/volume-b98c04b6228d | 0 | 0 | 0 |
| nats | backup-nats-streams-29910450 | CronJob/backup-nats-streams | 0 | 1 | 0 |
| nats | backup-nats-streams-29911890 | CronJob/backup-nats-streams | 0 | 1 | 0 |
| nats | backup-nats-streams-29913330 | CronJob/backup-nats-streams | 0 | 1 | 0 |
| nats | volsync-src-volume-bf2e7be6c2ff | ReplicationSource/volume-bf2e7be6c2ff | 0 | 0 | 0 |
| nats | volsync-src-volume-cedf723508b6 | ReplicationSource/volume-cedf723508b6 | 0 | 0 | 0 |
| nats | volsync-src-volume-f49adedad17d | ReplicationSource/volume-f49adedad17d | 0 | 0 | 0 |
| ntfy | volsync-src-ntfy-data | ReplicationSource/ntfy-data | 0 | 0 | 0 |
| onetak | volsync-src-volume-5503f74cbdce | ReplicationSource/volume-5503f74cbdce | 0 | 0 | 0 |
| onetak | volsync-src-volume-adf3fcd472a7 | ReplicationSource/volume-adf3fcd472a7 | 0 | 0 | 0 |
| onetak | volsync-src-volume-cafdaa0bfb4a | ReplicationSource/volume-cafdaa0bfb4a | 0 | 0 | 0 |
| onetak | volsync-src-volume-e0dfcd35f5a7 | ReplicationSource/volume-e0dfcd35f5a7 | 0 | 0 | 0 |
| onetak | volsync-src-volume-e39c1f238e64 | ReplicationSource/volume-e39c1f238e64 | 0 | 0 | 0 |
| openremote | volsync-src-openremote-database | ReplicationSource/openremote-database | 0 | 0 | 0 |
| openremote | volsync-src-openremote-storage | ReplicationSource/openremote-storage | 0 | 0 | 0 |
| ops | backup-cluster-recovery-29927760 | CronJob/backup-cluster-recovery | 0 | 1 | 0 |
| ops | backup-cluster-recovery-29929200 | CronJob/backup-cluster-recovery | 0 | 1 | 0 |
| ops | backup-cluster-recovery-29930640 | CronJob/backup-cluster-recovery | 0 | 1 | 0 |
| ops | backup-offsite-copy-29929980 | CronJob/backup-offsite-copy | 0 | 1 | 0 |
| ops | health-keeper-29922335 | CronJob/health-keeper | 0 | 0 | 1 |
| ops | health-keeper-29922340 | CronJob/health-keeper | 0 | 0 | 1 |
| ops | health-keeper-29930850 | CronJob/health-keeper | 0 | 1 | 0 |
| ops | health-keeper-29930855 | CronJob/health-keeper | 0 | 1 | 0 |
| ops | health-keeper-29930860 | CronJob/health-keeper | 0 | 1 | 0 |
| stac | stac-pgstac-migrate |  | 0 | 1 | 0 |
| stac-validation | stac-validation-age |  | 0 | 1 | 0 |
| stac-validation | stac-validation-control |  | 0 | 1 | 0 |
| takml | volsync-src-volume-0800db843c3a | ReplicationSource/volume-0800db843c3a | 0 | 0 | 0 |
| takml | volsync-src-volume-45a600854340 | ReplicationSource/volume-45a600854340 | 0 | 0 | 0 |
| takserver | backup-takserver-postgres-29910360 | CronJob/backup-takserver-postgres | 0 | 1 | 0 |
| takserver | backup-takserver-postgres-29911800 | CronJob/backup-takserver-postgres | 0 | 1 | 0 |
| takserver | backup-takserver-postgres-29913240 | CronJob/backup-takserver-postgres | 0 | 1 | 0 |
| takserver | cot-retention-29913900 | CronJob/cot-retention | 0 | 1 | 0 |
| takserver | cot-retention-29914140 | CronJob/cot-retention | 0 | 1 | 0 |
| takserver | cot-retention-29914380 | CronJob/cot-retention | 0 | 1 | 0 |
| takserver | volsync-src-volume-2b88c0eca294 | ReplicationSource/volume-2b88c0eca294 | 0 | 0 | 0 |
| takserver | volsync-src-volume-31bf7f4ddcf1 | ReplicationSource/volume-31bf7f4ddcf1 | 0 | 0 | 0 |
| takserver | volsync-src-volume-b5898fcc79f1 | ReplicationSource/volume-b5898fcc79f1 | 0 | 0 | 0 |
| takserver | volsync-src-volume-ca153ea90369 | ReplicationSource/volume-ca153ea90369 | 0 | 0 | 0 |
| takserver | volsync-src-volume-cccc1afaa021 | ReplicationSource/volume-cccc1afaa021 | 0 | 0 | 0 |
| vaultwarden | vaultwarden-sqlite-backup-29913920 | CronJob/vaultwarden-sqlite-backup | 0 | 1 | 0 |
| vaultwarden | volsync-src-vaultwarden-data | ReplicationSource/vaultwarden-data | 0 | 0 | 0 |

## Services (148)

| Namespace | Name | Type | Ports | Ready endpoint targets |
| --- | --- | --- | --- | --- |
| agent-fabric | agent-console | ClusterIP | 3300/TCP | 0 |
| agent-fabric | agent-tap | ClusterIP | 8088/TCP | 0 |
| agent-fabric | gate-outpost | ClusterIP | 9000/TCP | 0 |
| argocd | argocd-applicationset-controller | ClusterIP | 7000/TCP | 0 |
| argocd | argocd-redis | ClusterIP | 6379/TCP | 1 |
| argocd | argocd-repo-server | ClusterIP | 8081/TCP | 1 |
| argocd | argocd-server | ClusterIP | 80/TCP,443/TCP | 1 |
| auth | authentik-postgres | ClusterIP | 5432/TCP | 0 |
| auth | authentik-redis | ClusterIP | 6379/TCP | 1 |
| auth | platform-auth-helm-authentik-server | ClusterIP | 80/TCP,443/TCP | 2 |
| backstage | argocd-mesh | ExternalName | 443/TCP | 0 |
| backstage | authentik-mesh | ExternalName | 443/TCP | 0 |
| backstage | backstage | ClusterIP | 7007/TCP | 0 |
| backstage | backstage-postgres | ClusterIP | 5432/TCP | 0 |
| backstage | portal-redirect | ClusterIP | 80/TCP | 0 |
| cert-manager | cert-manager | ClusterIP | 9402/TCP | 1 |
| cert-manager | cert-manager-cainjector | ClusterIP | 9402/TCP | 1 |
| cert-manager | cert-manager-webhook | ClusterIP | 443/TCP,9402/TCP | 1 |
| clickhouse | chi-onemind-onemind-0-0 | ClusterIP | 9000/TCP,8123/TCP,9009/TCP | 0 |
| clickhouse | clickhouse-onemind | ClusterIP | 8123/TCP,9000/TCP | 0 |
| cloudtak | cloudtak-api | ClusterIP | 5000/TCP | 0 |
| cloudtak | cloudtak-tiles | ClusterIP | 5002/TCP | 0 |
| cloudtak | takserver | ExternalName | 8089/TCP,8443/TCP,8446/TCP | 0 |
| cnpg-system | barman-cloud | ClusterIP | 9090/TCP | 1 |
| cnpg-system | cnpg-webhook-service | ClusterIP | 443/TCP | 1 |
| default | kubernetes | ClusterIP | 443/TCP | 0 |
| falco | falco-falcosidekick | ClusterIP | 2801/TCP,2810/TCP | 1 |
| forgejo | forgejo | ClusterIP | 3000/TCP | 0 |
| gatus | gate-outpost | ClusterIP | 9000/TCP | 0 |
| gatus | gatus | ClusterIP | 8080/TCP | 0 |
| headlamp | gate-outpost | ClusterIP | 9000/TCP | 0 |
| headlamp | headlamp | ClusterIP | 4466/TCP | 0 |
| hermes | omos-dell-zeus | ExternalName | 22/TCP | 0 |
| hermes | omos-ha-edge | ExternalName | 8123/TCP | 0 |
| hermes | omos-mbp | ExternalName | 22/TCP | 0 |
| hermes | omos-s24 | ExternalName | 8022/TCP | 0 |
| hermes | onemind-hermes | ClusterIP | 9119/TCP,9120/TCP | 1 |
| hermes | onemind-mcp | ClusterIP | 8000/TCP | 1 |
| home-assistant | home-assistant | ClusterIP | 8123/TCP | 0 |
| ingress-nginx | ingress-nginx-controller | LoadBalancer | 80/TCP,443/TCP | 2 |
| ingress-nginx | ingress-nginx-controller-admission | ClusterIP | 443/TCP | 2 |
| karakeep | chrome | ClusterIP | 9222/TCP | 0 |
| karakeep | meilisearch | ClusterIP | 7700/TCP | 0 |
| karakeep | web | ClusterIP | 3000/TCP | 0 |
| kube-system | cilium-agent | ClusterIP | 9964/TCP | 1 |
| kube-system | gate-outpost | ClusterIP | 9000/TCP | 1 |
| kube-system | hubble-metrics | ClusterIP | 9965/TCP | 1 |
| kube-system | hubble-peer | ClusterIP | 443/TCP | 1 |
| kube-system | hubble-relay | ClusterIP | 80/TCP | 1 |
| kube-system | hubble-ui | ClusterIP | 80/TCP | 1 |
| kube-system | kube-dns | ClusterIP | 53/UDP,53/TCP,9153/TCP | 1 |
| kube-system | metrics-server | ClusterIP | 443/TCP | 1 |
| kube-system | monitoring-kube-prometheus-coredns | ClusterIP | 9153/TCP | 1 |
| kube-system | monitoring-kube-prometheus-kube-etcd | ClusterIP | 2381/TCP | 0 |
| kube-system | monitoring-kube-prometheus-kubelet | ClusterIP | 10250/TCP,4194/TCP,10255/TCP | 4 |
| kube-system | platform-clickhouse-operator-metrics | ClusterIP | 8888/TCP,9999/TCP | 0 |
| kube-system | sealed-secrets-controller | ClusterIP | 8080/TCP | 1 |
| kube-system | sealed-secrets-controller-metrics | ClusterIP | 8081/TCP | 1 |
| kyverno | kyverno-background-controller-metrics | ClusterIP | 8000/TCP | 1 |
| kyverno | kyverno-cleanup-controller | ClusterIP | 443/TCP | 1 |
| kyverno | kyverno-cleanup-controller-metrics | ClusterIP | 8000/TCP | 1 |
| kyverno | kyverno-reports-controller-metrics | ClusterIP | 8000/TCP | 1 |
| kyverno | kyverno-svc | ClusterIP | 443/TCP | 1 |
| kyverno | kyverno-svc-metrics | ClusterIP | 8000/TCP | 1 |
| langfuse | langfuse-redis | ClusterIP | 6379/TCP | 0 |
| langfuse | langfuse-web | ClusterIP | 3000/TCP | 0 |
| monitoring | alertmanager-operated | ClusterIP | 9093/TCP,9094/TCP,9094/UDP | 0 |
| monitoring | loki | ClusterIP | 3100/TCP,9095/TCP | 0 |
| monitoring | loki-gateway | ClusterIP | 80/TCP | 0 |
| monitoring | loki-headless | ClusterIP | 3100/TCP | 0 |
| monitoring | loki-memberlist | ClusterIP | 7946/TCP | 0 |
| monitoring | monitoring-grafana | ClusterIP | 80/TCP | 0 |
| monitoring | monitoring-kube-prometheus-alertmanager | ClusterIP | 9093/TCP,8080/TCP | 0 |
| monitoring | monitoring-kube-prometheus-operator | ClusterIP | 443/TCP | 0 |
| monitoring | monitoring-kube-prometheus-prometheus | ClusterIP | 9090/TCP,8080/TCP | 0 |
| monitoring | monitoring-kube-state-metrics | ClusterIP | 8080/TCP | 0 |
| monitoring | monitoring-prometheus-node-exporter | ClusterIP | 9100/TCP | 1 |
| monitoring | prometheus-operated | ClusterIP | 9090/TCP | 0 |
| n8n | n8n | ClusterIP | 5678/TCP | 0 |
| nats | nats | ClusterIP | 4222/TCP,7422/TCP,8080/TCP | 0 |
| nats | nats-headless | ClusterIP | 4222/TCP,7422/TCP,8080/TCP,6222/TCP,8222/TCP | 0 |
| nats | nats-leafz-exporter | ClusterIP | 7777/TCP | 0 |
| nats | nats-surveyor | ClusterIP | 7777/TCP | 0 |
| nats | nui | ClusterIP | 31311/TCP | 0 |
| nats | nui-auth | ClusterIP | 9000/TCP | 0 |
| nats | omos-nats | LoadBalancer | 4222/TCP,7422/TCP,8080/TCP | 0 |
| ntfy | ntfy | ClusterIP | 8080/TCP | 0 |
| onemind-core | onemind-core | ClusterIP | 8080/TCP | 0 |
| onemind-core | onemind-core-dapr | ClusterIP | 80/TCP,50001/TCP,50002/TCP,9090/TCP | 0 |
| onemind-core | openfga | ClusterIP | 8081/TCP,8080/TCP,2112/TCP | 0 |
| onemind-data | onemind-data-r | ClusterIP | 5432/TCP | 3 |
| onemind-data | onemind-data-ro | ClusterIP | 5432/TCP | 2 |
| onemind-data | onemind-data-rw | ClusterIP | 5432/TCP | 1 |
| onetak | broker | ClusterIP | 6379/TCP | 0 |
| onetak | nodeodm | ClusterIP | 3000/TCP | 0 |
| onetak | onetak-media | ClusterIP | 8554/TCP,1935/TCP,8888/TCP,8889/TCP,8890/UDP,4000/TCP | 0 |
| onetak | tak-portal | ClusterIP | 8080/TCP | 0 |
| onetak | tile38 | ClusterIP | 9851/TCP | 0 |
| onetak | tileserver-gl | ClusterIP | 8080/TCP | 0 |
| onetak | webodm | ClusterIP | 8000/TCP | 0 |
| onetak | webodm-db | ClusterIP | 5432/TCP | 0 |
| opencost | gate-outpost | ClusterIP | 9000/TCP | 0 |
| opencost | opencost | ClusterIP | 9003/TCP,8081/TCP,9090/TCP | 0 |
| openremote | keycloak | ClusterIP | 8080/TCP | 0 |
| openremote | manager | ClusterIP | 8080/TCP,1883/TCP | 0 |
| openremote | postgresql | ClusterIP | 5432/TCP | 0 |
| openremote | proxy | ClusterIP | 8080/TCP | 0 |
| ops | platform-volsync-metrics | ClusterIP | 8443/TCP | 1 |
| stac | gate-outpost | ClusterIP | 9000/TCP | 0 |
| stac | stac-api | ClusterIP | 8080/TCP | 0 |
| stac | stac-api-writer | ClusterIP | 8080/TCP | 0 |
| stac | stac-browser | ClusterIP | 8080/TCP | 0 |
| tailscale | ts-argocd-mesh-k7vpp | ClusterIP | 443/TCP,9002/TCP | 1 |
| tailscale | ts-argocd-slkzh | ClusterIP |  | 1 |
| tailscale | ts-authentik-mesh-wvznw | ClusterIP | 443/TCP,9002/TCP | 1 |
| tailscale | ts-fedhub-tailnet-gzz6j | ClusterIP |  | 1 |
| tailscale | ts-omos-dell-zeus-f7vnz | ClusterIP |  | 1 |
| tailscale | ts-omos-ha-edge-rlv6k | ClusterIP |  | 1 |
| tailscale | ts-omos-mbp-hgq9w | ClusterIP |  | 1 |
| tailscale | ts-omos-nats-fs6r4 | ClusterIP |  | 1 |
| tailscale | ts-omos-s24-44l4v | ClusterIP |  | 1 |
| tailscale | ts-onemind-auth-4w5hk | ClusterIP |  | 1 |
| tailscale | ts-tak-tailnet-jtgn4 | ClusterIP |  | 1 |
| takml | takml-server | ClusterIP | 8234/TCP | 0 |
| takserver | fedhub-fed | ClusterIP | 9101/TCP,9102/TCP | 0 |
| takserver | fedhub-mongodb | ClusterIP | 27017/TCP | 0 |
| takserver | fedhub-tailnet | LoadBalancer | 9100/TCP,9443/TCP | 0 |
| takserver | fedhub-ui | ClusterIP | 9100/TCP,9443/TCP | 0 |
| takserver | murmur | ClusterIP | 64738/TCP,64738/UDP | 0 |
| takserver | tak-ldap | ClusterIP | 389/TCP,636/TCP | 0 |
| takserver | tak-nats-leaf | ClusterIP | 4222/TCP | 0 |
| takserver | tak-tailnet | LoadBalancer | 8089/TCP,8443/TCP,8446/TCP,64738/TCP | 0 |
| takserver | takserver | ExternalName |  | 0 |
| takserver | takserver-api-service | ClusterIP | 8443/TCP,8444/TCP,8446/TCP | 0 |
| takserver | takserver-ignite | ClusterIP | 11211/TCP,47100/TCP,47500/TCP,49112/TCP,10800/TCP,8080/TCP,10900/TCP | 0 |
| takserver | takserver-messaging-service | ClusterIP | 8089/TCP,9000/TCP,9001/TCP | 0 |
| takserver | takserver-nats | ClusterIP | 4222/TCP | 0 |
| takserver | takserver-nats-headless | ClusterIP | 4222/TCP,8222/TCP | 0 |
| takserver | takserver-postgresql | ClusterIP | 5432/TCP | 0 |
| takserver | takserver-postgresql-hl | ClusterIP | 5432/TCP | 0 |
| thingsboard | thingsboard | ClusterIP | 8080/TCP,1883/TCP | 0 |
| tool-gateway | agentgateway | ClusterIP | 8080/TCP | 1 |
| tool-gateway | execute-gate | ClusterIP | 8080/TCP | 0 |
| tool-gateway | mcp-clickhouse | ClusterIP | 8000/TCP | 0 |
| tool-gateway | mcp-kubernetes | ClusterIP | 8080/TCP | 1 |
| trivy-system | trivy-operator | ClusterIP | 80/TCP | 0 |
| vaultwarden | vaultwarden | ClusterIP | 80/TCP | 0 |
| velero | velero | ClusterIP | 8085/TCP | 1 |

## Ingresses (32)

| Namespace | Name | Class | Backend services |
| --- | --- | --- | --- |
| agent-fabric | agent-console | tailscale | gate-outpost |
| agent-fabric | agent-tap | tailscale | gate-outpost |
| argocd | argocd | tailscale | argocd-server |
| auth | authentik-ingress | nginx | platform-auth-helm-authentik-server |
| auth | onemind-auth | tailscale | platform-auth-helm-authentik-server |
| backstage | onemind-preview | tailscale | portal-redirect |
| backstage | portal | tailscale | backstage |
| cloudtak | cloudtak | tailscale | cloudtak-api |
| cloudtak | cloudtak-tiles | tailscale | cloudtak-tiles |
| forgejo | forgejo | tailscale | forgejo |
| gatus | gatus | tailscale | gate-outpost |
| headlamp | headlamp | tailscale | gate-outpost |
| hermes | onemind-hermes | tailscale | onemind-hermes |
| hermes | onemind-hermes-web | tailscale | onemind-hermes |
| home-assistant | home-assistant | tailscale | home-assistant |
| karakeep | karakeep | tailscale | web |
| kube-system | hubble | tailscale | gate-outpost |
| langfuse | langfuse | tailscale | langfuse-web |
| monitoring | grafana | tailscale | monitoring-grafana |
| n8n | n8n | tailscale | n8n |
| nats | nats-ws-ingress | nginx | nats |
| nats | nui | tailscale | nui-auth |
| ntfy | ntfy | tailscale | ntfy |
| onetak | geo-services-ingress | nginx | tileserver-gl |
| onetak | onetak-ingress | nginx | tak-portal |
| onetak | tak-portal-ingress | tailscale | tak-portal |
| opencost | opencost | tailscale | gate-outpost |
| openremote | openremote | tailscale | proxy |
| stac | stac | tailscale | stac-api |
| stac | stac-browser | tailscale | gate-outpost |
| thingsboard | thingsboard | tailscale | thingsboard |
| vaultwarden | vaultwarden | tailscale | vaultwarden |

## Argo CD Applications (65)

| Namespace | Name | Destination namespace | Health | Sync |
| --- | --- | --- | --- | --- |
| argocd | app-of-apps | argocd | Healthy | OutOfSync |
| argocd | ecosystem-barman | cnpg-system | Healthy | Synced |
| argocd | ecosystem-cnpg | cnpg-system | Healthy | Synced |
| argocd | ecosystem-falco | falco | Healthy | Synced |
| argocd | ecosystem-kyverno |  | Healthy | Synced |
| argocd | ecosystem-langfuse | langfuse | Healthy | OutOfSync |
| argocd | ecosystem-onemind-core | onemind-core | Healthy | OutOfSync |
| argocd | ecosystem-opencost | opencost | Healthy | OutOfSync |
| argocd | ecosystem-openfga | onemind-core | Healthy | OutOfSync |
| argocd | ecosystem-trivy-operator | trivy-system | Healthy | OutOfSync |
| argocd | ecosystem-velero | velero | Healthy | Synced |
| argocd | edge-cert-manager | cert-manager | Healthy | Synced |
| argocd | edge-ingress-nginx | ingress-nginx | Healthy | Synced |
| argocd | edge-nack | nats | Healthy | OutOfSync |
| argocd | edge-tailscale-operator | tailscale | Healthy | Synced |
| argocd | monitoring-kube-prometheus-stack | monitoring | Healthy | OutOfSync |
| argocd | monitoring-loki | monitoring | Healthy | OutOfSync |
| argocd | monitoring-otel-collector | monitoring | Healthy | Synced |
| argocd | platform-agent-fabric | agent-fabric | Healthy | OutOfSync |
| argocd | platform-argocd | argocd | Healthy | Synced |
| argocd | platform-auth-helm | auth | Healthy | Synced |
| argocd | platform-auth-infra | auth | Healthy | Synced |
| argocd | platform-backstage | backstage | Healthy | OutOfSync |
| argocd | platform-backups | ops | Healthy | OutOfSync |
| argocd | platform-clickhouse-operator | kube-system | Healthy | OutOfSync |
| argocd | platform-cloudtak | cloudtak | Healthy | OutOfSync |
| argocd | platform-core |  | Healthy | Synced |
| argocd | platform-ecosystem-applications | argocd | Healthy | OutOfSync |
| argocd | platform-ecosystem-foundation | argocd | Healthy | OutOfSync |
| argocd | platform-ecosystem-resources | argocd | Healthy | OutOfSync |
| argocd | platform-fedhub | takserver | Healthy | OutOfSync |
| argocd | platform-forgejo | forgejo | Healthy | OutOfSync |
| argocd | platform-gatus | gatus | Healthy | OutOfSync |
| argocd | platform-hermes-base | hermes | Healthy | Synced |
| argocd | platform-home-assistant | home-assistant | Healthy | OutOfSync |
| argocd | platform-karakeep | karakeep | Healthy | OutOfSync |
| argocd | platform-kube | kube | Healthy | OutOfSync |
| argocd | platform-metrics-server | kube-system | Healthy | Synced |
| argocd | platform-monitoring | monitoring | Healthy | OutOfSync |
| argocd | platform-n8n | n8n | Healthy | OutOfSync |
| argocd | platform-nats | nats | Healthy | OutOfSync |
| argocd | platform-nats-streams | nats | Healthy | Synced |
| argocd | platform-nats-tools | nats | Healthy | OutOfSync |
| argocd | platform-ntfy | ntfy | Healthy | OutOfSync |
| argocd | platform-observability | clickhouse | Healthy | Synced |
| argocd | platform-omos | feeds | Healthy | OutOfSync |
| argocd | platform-omos-entity | feeds | Missing | OutOfSync |
| argocd | platform-onemind-hermes | hermes | Healthy | Synced |
| argocd | platform-onemind-mcp | hermes | Healthy | Synced |
| argocd | platform-onetak | onetak | Healthy | OutOfSync |
| argocd | platform-openremote | openremote | Healthy | OutOfSync |
| argocd | platform-ops | ops | Healthy | Synced |
| argocd | platform-policy | onemind-core | Missing | OutOfSync |
| argocd | platform-redpanda-connect | feeds | Healthy | OutOfSync |
| argocd | platform-security | argocd | Healthy | OutOfSync |
| argocd | platform-stac | stac | Healthy | OutOfSync |
| argocd | platform-stac-validation | stac-validation | Healthy | Synced |
| argocd | platform-takml | takml | Healthy | OutOfSync |
| argocd | platform-takserver | takserver | Healthy | OutOfSync |
| argocd | platform-takserver-tak-client | takserver | Missing | OutOfSync |
| argocd | platform-thingsboard | thingsboard | Healthy | OutOfSync |
| argocd | platform-tool-gateway | tool-gateway | Progressing | Synced |
| argocd | platform-vaultwarden | vaultwarden | Healthy | OutOfSync |
| argocd | platform-volsync | ops | Healthy | Synced |
| argocd | platform-volume-backups | ops | Healthy | OutOfSync |

## Helm releases (10)

| Namespace | Release | Status | Chart | Revision |
| --- | --- | --- | --- | --- |
| argocd | argocd | deployed | argo-cd-10.1.2 | 4 |
| cert-manager | cert-manager | deployed | cert-manager-v1.20.3 | 5 |
| ingress-nginx | ingress-nginx | deployed | ingress-nginx-4.15.1 | 1 |
| monitoring | loki | deployed | loki-7.0.0 | 5 |
| monitoring | monitoring | deployed | kube-prometheus-stack-87.16.1 | 9 |
| monitoring | otel-collector | deployed | opentelemetry-collector-0.165.0 | 3 |
| nats | nack | deployed | nack-0.34.0 | 4 |
| nats | nats | failed | nats-2.14.2 | 11 |
| tailscale | tailscale-operator | deployed | tailscale-operator-1.98.4 | 3 |
| takserver | takserver | deployed | takserver-4.6.0 | 34 |

## PersistentVolumeClaims (82)

| Namespace | Claim | Phase | Capacity | StorageClass | Volume |
| --- | --- | --- | --- | --- | --- |
| clickhouse | data-storage-chi-onemind-onemind-0-0-0 | Bound | 20Gi | do-block-storage-retain | pvc-3e10d1de-02bc-48f3-bb9f-6922f3a23851 |
| clickhouse | volsync-src-volume-ab4fbd87295d-cache | Bound | 1Gi | do-block-storage | pvc-0ad720ee-b3ca-4572-b77e-3b09f2eda680 |
| clickhouse | volsync-volume-ab4fbd87295d-src | Bound | 20Gi | do-block-storage | pvc-0728884e-2dc6-4156-95bf-4dbed67bdd42 |
| forgejo | forgejo-data | Bound | 5Gi | do-block-storage-retain | pvc-96ef218f-1704-459b-b7fb-6603b391666e |
| forgejo | volsync-src-forgejo-data-cache | Bound | 1Gi | do-block-storage | pvc-b9f71896-bd1c-4146-9603-48c4636ebb2d |
| hermes | onemind-hermes-data | Bound | 100Gi | do-block-storage-retain | pvc-f6e10599-4afd-4a86-b42a-fcf26fec6345 |
| hermes | volsync-src-onemind-hermes-data-cache | Bound | 1Gi | do-block-storage | pvc-63188c0a-a24b-44de-bc77-dac442a989e4 |
| home-assistant | home-assistant-config | Bound | 5Gi | do-block-storage-retain | pvc-3dcebc0d-b183-4fa6-b2cb-7693e4d1f216 |
| home-assistant | volsync-home-assistant-config-src | Bound | 5Gi | do-block-storage | pvc-6294db9c-ac54-4a20-902e-011911304043 |
| home-assistant | volsync-src-home-assistant-config-cache | Bound | 1Gi | do-block-storage | pvc-81fadd1d-b7dd-40a1-9d5a-d9330c423122 |
| karakeep | data-pvc | Bound | 5Gi | do-block-storage-retain | pvc-a62ab80a-e5dd-4cc0-9563-c44bdb6994a5 |
| karakeep | meilisearch-pvc | Bound | 2Gi | do-block-storage-retain | pvc-2af05fd2-d6c8-4795-848b-7fc7f2e01cb5 |
| karakeep | volsync-karakeep-data-src | Bound | 5Gi | do-block-storage | pvc-547d42d4-23f3-439e-ad11-065cbdbd7a17 |
| karakeep | volsync-karakeep-meilisearch-src | Bound | 2Gi | do-block-storage | pvc-1f841973-bed3-42fc-9d32-465ad6dcd1a4 |
| karakeep | volsync-src-karakeep-data-cache | Bound | 1Gi | do-block-storage | pvc-4c108b54-9e39-49d0-a0df-69740da715c7 |
| karakeep | volsync-src-karakeep-meilisearch-cache | Bound | 1Gi | do-block-storage | pvc-89200aa8-4826-4efd-871a-d9171ff4a9ab |
| monitoring | grafana-data | Bound | 5Gi | do-block-storage-retain | pvc-1e0f4030-cbf6-4bab-af0f-387e0a8fb41b |
| monitoring | prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0 | Bound | 20Gi | do-block-storage | pvc-4f24ac37-bc5c-4cc7-86dd-40141b07c350 |
| monitoring | volsync-src-volume-0a77d3a320c8-cache | Bound | 1Gi | do-block-storage | pvc-e4149799-f292-46a0-bb34-7d8342053abb |
| n8n | n8n-data | Bound | 2Gi | do-block-storage-retain | pvc-66f6cd07-cc65-41e4-91c5-ee42be1eda2b |
| n8n | volsync-src-volume-b98c04b6228d-cache | Bound | 1Gi | do-block-storage | pvc-f6937aaf-b3ac-4bb2-8bfc-eaa17a95570e |
| n8n | volsync-volume-b98c04b6228d-src | Bound | 2Gi | do-block-storage | pvc-57756b8b-ce99-4bd7-b03f-3db95f11757c |
| nats | nats-js-nats-0 | Bound | 20Gi | do-block-storage-retain | pvc-df74a12b-46fc-4059-897e-f5e909a266db |
| nats | nats-js-nats-1 | Bound | 20Gi | do-block-storage-retain | pvc-4b3f1a3a-819c-4370-b982-a196be5a3821 |
| nats | nats-js-nats-2 | Bound | 20Gi | do-block-storage-retain | pvc-2e26f698-3712-413c-a0fe-ae4e4049a832 |
| nats | volsync-src-volume-bf2e7be6c2ff-cache | Bound | 1Gi | do-block-storage | pvc-d6ce1d78-1f9c-4c90-883c-dd9e56e03fb3 |
| nats | volsync-src-volume-cedf723508b6-cache | Bound | 1Gi | do-block-storage | pvc-c72ea155-dab3-42e9-acb2-8d17da843bf5 |
| nats | volsync-src-volume-f49adedad17d-cache | Bound | 1Gi | do-block-storage | pvc-6c41793a-b494-4b48-a378-d45c8bffb910 |
| nats | volsync-volume-bf2e7be6c2ff-src | Bound | 20Gi | do-block-storage | pvc-0e7a2c6c-ddb8-4cdc-93b6-8b46069d04a6 |
| nats | volsync-volume-cedf723508b6-src | Bound | 20Gi | do-block-storage | pvc-f131f9dc-01cd-4552-8c48-3aeae50f45a1 |
| nats | volsync-volume-f49adedad17d-src | Bound | 20Gi | do-block-storage | pvc-70dc5430-7985-4548-9533-a13fba201662 |
| ntfy | ntfy-data | Bound | 2Gi | do-block-storage-retain | pvc-96577c8f-74a5-4dd1-ab03-fcbafc54d2db |
| ntfy | volsync-ntfy-data-src | Bound | 2Gi | do-block-storage | pvc-f7c31b5b-3039-4ae1-b846-f3b0eeb53d12 |
| ntfy | volsync-src-ntfy-data-cache | Bound | 1Gi | do-block-storage | pvc-5685a53d-aa1c-475e-84ad-49a90f1a69dd |
| onemind-data | onemind-data-1 | Bound | 10Gi | do-block-storage-retain | pvc-336f7f7c-6663-4bc4-b59c-a2971139312c |
| onemind-data | onemind-data-2 | Bound | 10Gi | do-block-storage-retain | pvc-10ab27f2-4c1f-41a8-882b-6a2b474c2b3c |
| onemind-data | onemind-data-3 | Bound | 10Gi | do-block-storage-retain | pvc-37d75d7e-6a82-4a80-b441-1899609d2d64 |
| onetak | nodeodm-data | Bound | 10Gi | do-block-storage-retain | pvc-792c73e0-f73b-49aa-941f-7b19040a907c |
| onetak | tile38-data | Bound | 2Gi | do-block-storage-retain | pvc-c73c3951-ab7e-4603-b663-89c20c46b0f8 |
| onetak | tileserver-tiles | Bound | 20Gi | do-block-storage-retain | pvc-bb4c8bba-51b6-4505-bf14-8886a072a9de |
| onetak | volsync-src-volume-5503f74cbdce-cache | Bound | 1Gi | do-block-storage | pvc-adc6a920-67a3-4e4e-a065-6157ec615a46 |
| onetak | volsync-src-volume-adf3fcd472a7-cache | Bound | 1Gi | do-block-storage | pvc-c6fb4587-04cf-4d59-b89e-7f0c8858be90 |
| onetak | volsync-src-volume-cafdaa0bfb4a-cache | Bound | 1Gi | do-block-storage | pvc-d33d71c0-fd78-4b68-b224-36c8d145bb01 |
| onetak | volsync-src-volume-e0dfcd35f5a7-cache | Bound | 1Gi | do-block-storage | pvc-b09aed10-ec54-4cf8-81b2-ffd5256cd192 |
| onetak | volsync-src-volume-e39c1f238e64-cache | Bound | 1Gi | do-block-storage | pvc-f49f2301-4c96-40ea-9db9-dd52599d0765 |
| onetak | volsync-volume-5503f74cbdce-src | Bound | 10Gi | do-block-storage | pvc-2d769995-d999-4039-aa4c-06fc91ad3bc8 |
| onetak | volsync-volume-adf3fcd472a7-src | Bound | 2Gi | do-block-storage | pvc-ae249e6b-f178-4b20-a01c-0673e11772ef |
| onetak | volsync-volume-cafdaa0bfb4a-src | Bound | 5Gi | do-block-storage | pvc-3c1be4a4-98f5-455a-8b18-aaff3c31d64b |
| onetak | volsync-volume-e0dfcd35f5a7-src | Bound | 5Gi | do-block-storage | pvc-89be270f-d0d3-4077-aae1-5ff9da2eb526 |
| onetak | volsync-volume-e39c1f238e64-src | Bound | 20Gi | do-block-storage | pvc-8ebae4fd-d55a-418a-a9ed-4e316fd0c639 |
| onetak | webodm-db-data | Bound | 5Gi | do-block-storage-retain | pvc-f9799980-c519-499c-b1c5-92a20b9e29e4 |
| onetak | webodm-media | Bound | 5Gi | do-block-storage-retain | pvc-4d6fc786-b302-4700-973a-c482f0d081fa |
| openremote | database | Bound | 10Gi | do-block-storage-retain | pvc-edf2657a-a4c1-492f-a99f-af1392535249 |
| openremote | storage | Bound | 5Gi | do-block-storage-retain | pvc-d667ff1f-eaea-4fac-bb6f-b2e8cadabdd8 |
| openremote | volsync-openremote-database-src | Bound | 10Gi | do-block-storage | pvc-9cd36130-fc2c-4b81-a5ea-a0e6644758d0 |
| openremote | volsync-openremote-storage-src | Bound | 5Gi | do-block-storage | pvc-5f9edd85-6f0f-4d8f-b669-c146969d3161 |
| openremote | volsync-src-openremote-database-cache | Bound | 1Gi | do-block-storage | pvc-945d5598-5962-46ea-ba93-f09d0ea87b25 |
| openremote | volsync-src-openremote-storage-cache | Bound | 1Gi | do-block-storage | pvc-ee0b5c94-1ed9-41e5-8162-9b9ed3f27754 |
| takml | takml-models | Bound | 2Gi | do-block-storage | pvc-362a3ed4-c5d7-4572-b98b-c22c6837af73 |
| takml | takml-server-jar | Bound | 1Gi | do-block-storage | pvc-cc752a8e-1d96-45b0-b9e2-0817df61c510 |
| takml | volsync-src-volume-0800db843c3a-cache | Bound | 1Gi | do-block-storage | pvc-0b704913-d2e1-49dc-80ec-15722fd14460 |
| takml | volsync-src-volume-45a600854340-cache | Bound | 1Gi | do-block-storage | pvc-d94bfe96-233c-4c41-af0e-4464028ee847 |
| takml | volsync-volume-0800db843c3a-src | Bound | 1Gi | do-block-storage | pvc-2c76dde0-d807-4710-a23d-44778bcae844 |
| takml | volsync-volume-45a600854340-src | Bound | 2Gi | do-block-storage | pvc-c020addb-a242-4447-a9fc-1a7cf589a163 |
| takserver | data-takserver-postgresql-0 | Bound | 10Gi | do-block-storage-retain | pvc-09d7c962-89eb-4327-9d43-cf25338ae296 |
| takserver | ldap-config-tak-ldap-0 | Bound | 1Gi | do-block-storage | pvc-d14388eb-7680-483d-8198-447151aa3d14 |
| takserver | ldap-data-tak-ldap-0 | Bound | 1Gi | do-block-storage | pvc-de870419-f658-4b80-8f46-5c13991cf6c0 |
| takserver | mongo-data-fedhub-mongodb-0 | Bound | 5Gi | do-block-storage | pvc-14f3be3b-f2e9-4228-96ef-edd973abb70f |
| takserver | takserver-nats-js-takserver-nats-0 | Bound | 10Gi | do-block-storage | pvc-649550e9-edc5-4ee4-a8aa-ccae5407de1b |
| takserver | volsync-src-volume-2b88c0eca294-cache | Bound | 1Gi | do-block-storage | pvc-4754fb96-c415-4e40-b2e4-5eaac052f9fe |
| takserver | volsync-src-volume-31bf7f4ddcf1-cache | Bound | 1Gi | do-block-storage | pvc-93b8f835-dc1c-4702-9999-237058710cbb |
| takserver | volsync-src-volume-b5898fcc79f1-cache | Bound | 1Gi | do-block-storage | pvc-df418431-2954-4156-b558-2a29d80400c5 |
| takserver | volsync-src-volume-ca153ea90369-cache | Bound | 1Gi | do-block-storage | pvc-77766edb-828d-482f-94c3-c9a9991ab3f7 |
| takserver | volsync-src-volume-cccc1afaa021-cache | Bound | 1Gi | do-block-storage | pvc-5a71ba67-fbc8-435d-a654-6e2b830ff36b |
| takserver | volsync-volume-2b88c0eca294-src | Bound | 10Gi | do-block-storage | pvc-9ca7bd72-4ff1-4a65-95b7-785bfa2ad52d |
| takserver | volsync-volume-31bf7f4ddcf1-src | Bound | 1Gi | do-block-storage | pvc-a5c34ea9-57a7-4c94-b833-910084cea074 |
| takserver | volsync-volume-b5898fcc79f1-src | Bound | 5Gi | do-block-storage | pvc-995459cd-ded0-4f71-abf9-39c3ed9e17a0 |
| takserver | volsync-volume-ca153ea90369-src | Bound | 1Gi | do-block-storage | pvc-78631cac-6642-43d1-963f-a9a730848358 |
| takserver | volsync-volume-cccc1afaa021-src | Bound | 10Gi | do-block-storage | pvc-8958209e-91da-4af7-bd5c-98f9531c3731 |
| vaultwarden | data-pvc | Bound | 5Gi | do-block-storage | pvc-162b8f51-5099-4bc9-9878-f756ac068f3a |
| vaultwarden | volsync-src-vaultwarden-data-cache | Bound | 1Gi | do-block-storage | pvc-d632b090-5e89-4a75-9563-c58580ba155b |
| vaultwarden | volsync-vaultwarden-data-src | Bound | 5Gi | do-block-storage | pvc-2d52f023-2688-41f9-972c-c75473f6accb |

## PersistentVolumes (84)

| Volume | Claim namespace | Claim | Phase | Capacity | Reclaim policy | CSI driver |
| --- | --- | --- | --- | --- | --- | --- |
| pvc-0728884e-2dc6-4156-95bf-4dbed67bdd42 | clickhouse | volsync-volume-ab4fbd87295d-src | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-09d7c962-89eb-4327-9d43-cf25338ae296 | takserver | data-takserver-postgresql-0 | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-0ad720ee-b3ca-4572-b77e-3b09f2eda680 | clickhouse | volsync-src-volume-ab4fbd87295d-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-0b704913-d2e1-49dc-80ec-15722fd14460 | takml | volsync-src-volume-0800db843c3a-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-0e7a2c6c-ddb8-4cdc-93b6-8b46069d04a6 | nats | volsync-volume-bf2e7be6c2ff-src | Bound | 20Gi | Delete | dobs.csi.digitalocean.com |
| pvc-10ab27f2-4c1f-41a8-882b-6a2b474c2b3c | onemind-data | onemind-data-2 | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-11d0020c-b9ad-41d9-9a0d-763bc36bf29c | onemind-data | onemind-data-3 | Released | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-14f3be3b-f2e9-4228-96ef-edd973abb70f | takserver | mongo-data-fedhub-mongodb-0 | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-162b8f51-5099-4bc9-9878-f756ac068f3a | vaultwarden | data-pvc | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-1e0f4030-cbf6-4bab-af0f-387e0a8fb41b | monitoring | grafana-data | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-1f841973-bed3-42fc-9d32-465ad6dcd1a4 | karakeep | volsync-karakeep-meilisearch-src | Bound | 2Gi | Delete | dobs.csi.digitalocean.com |
| pvc-2af05fd2-d6c8-4795-848b-7fc7f2e01cb5 | karakeep | meilisearch-pvc | Bound | 2Gi | Retain | dobs.csi.digitalocean.com |
| pvc-2c76dde0-d807-4710-a23d-44778bcae844 | takml | volsync-volume-0800db843c3a-src | Bound | 1Gi | Delete | dobs.csi.digitalocean.com |
| pvc-2d52f023-2688-41f9-972c-c75473f6accb | vaultwarden | volsync-vaultwarden-data-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-2d769995-d999-4039-aa4c-06fc91ad3bc8 | onetak | volsync-volume-5503f74cbdce-src | Bound | 10Gi | Delete | dobs.csi.digitalocean.com |
| pvc-2e26f698-3712-413c-a0fe-ae4e4049a832 | nats | nats-js-nats-2 | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-336f7f7c-6663-4bc4-b59c-a2971139312c | onemind-data | onemind-data-1 | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-362a3ed4-c5d7-4572-b98b-c22c6837af73 | takml | takml-models | Bound | 2Gi | Retain | dobs.csi.digitalocean.com |
| pvc-37d75d7e-6a82-4a80-b441-1899609d2d64 | onemind-data | onemind-data-3 | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-3c1be4a4-98f5-455a-8b18-aaff3c31d64b | onetak | volsync-volume-cafdaa0bfb4a-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-3dcebc0d-b183-4fa6-b2cb-7693e4d1f216 | home-assistant | home-assistant-config | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-3e10d1de-02bc-48f3-bb9f-6922f3a23851 | clickhouse | data-storage-chi-onemind-onemind-0-0-0 | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-4754fb96-c415-4e40-b2e4-5eaac052f9fe | takserver | volsync-src-volume-2b88c0eca294-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-4b3f1a3a-819c-4370-b982-a196be5a3821 | nats | nats-js-nats-1 | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-4c108b54-9e39-49d0-a0df-69740da715c7 | karakeep | volsync-src-karakeep-data-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-4d6fc786-b302-4700-973a-c482f0d081fa | onetak | webodm-media | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-4f24ac37-bc5c-4cc7-86dd-40141b07c350 | monitoring | prometheus-monitoring-kube-prometheus-prometheus-db-prometheus-monitoring-kube-prometheus-prometheus-0 | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-547d42d4-23f3-439e-ad11-065cbdbd7a17 | karakeep | volsync-karakeep-data-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-5685a53d-aa1c-475e-84ad-49a90f1a69dd | ntfy | volsync-src-ntfy-data-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-57756b8b-ce99-4bd7-b03f-3db95f11757c | n8n | volsync-volume-b98c04b6228d-src | Bound | 2Gi | Delete | dobs.csi.digitalocean.com |
| pvc-5a71ba67-fbc8-435d-a654-6e2b830ff36b | takserver | volsync-src-volume-cccc1afaa021-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-5f9edd85-6f0f-4d8f-b669-c146969d3161 | openremote | volsync-openremote-storage-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-6125d708-8099-4cd7-819f-060cf7f0fa58 | onemind-data | onemind-data-1 | Released | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-6294db9c-ac54-4a20-902e-011911304043 | home-assistant | volsync-home-assistant-config-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-63188c0a-a24b-44de-bc77-dac442a989e4 | hermes | volsync-src-onemind-hermes-data-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-649550e9-edc5-4ee4-a8aa-ccae5407de1b | takserver | takserver-nats-js-takserver-nats-0 | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-66f6cd07-cc65-41e4-91c5-ee42be1eda2b | n8n | n8n-data | Bound | 2Gi | Retain | dobs.csi.digitalocean.com |
| pvc-6c41793a-b494-4b48-a378-d45c8bffb910 | nats | volsync-src-volume-f49adedad17d-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-70dc5430-7985-4548-9533-a13fba201662 | nats | volsync-volume-f49adedad17d-src | Bound | 20Gi | Delete | dobs.csi.digitalocean.com |
| pvc-77766edb-828d-482f-94c3-c9a9991ab3f7 | takserver | volsync-src-volume-ca153ea90369-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-78631cac-6642-43d1-963f-a9a730848358 | takserver | volsync-volume-ca153ea90369-src | Bound | 1Gi | Delete | dobs.csi.digitalocean.com |
| pvc-792c73e0-f73b-49aa-941f-7b19040a907c | onetak | nodeodm-data | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-81fadd1d-b7dd-40a1-9d5a-d9330c423122 | home-assistant | volsync-src-home-assistant-config-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-89200aa8-4826-4efd-871a-d9171ff4a9ab | karakeep | volsync-src-karakeep-meilisearch-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-8958209e-91da-4af7-bd5c-98f9531c3731 | takserver | volsync-volume-cccc1afaa021-src | Bound | 10Gi | Delete | dobs.csi.digitalocean.com |
| pvc-89be270f-d0d3-4077-aae1-5ff9da2eb526 | onetak | volsync-volume-e0dfcd35f5a7-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-8ebae4fd-d55a-418a-a9ed-4e316fd0c639 | onetak | volsync-volume-e39c1f238e64-src | Bound | 20Gi | Delete | dobs.csi.digitalocean.com |
| pvc-93b8f835-dc1c-4702-9999-237058710cbb | takserver | volsync-src-volume-31bf7f4ddcf1-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-945d5598-5962-46ea-ba93-f09d0ea87b25 | openremote | volsync-src-openremote-database-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-96577c8f-74a5-4dd1-ab03-fcbafc54d2db | ntfy | ntfy-data | Bound | 2Gi | Retain | dobs.csi.digitalocean.com |
| pvc-96ef218f-1704-459b-b7fb-6603b391666e | forgejo | forgejo-data | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-995459cd-ded0-4f71-abf9-39c3ed9e17a0 | takserver | volsync-volume-b5898fcc79f1-src | Bound | 5Gi | Delete | dobs.csi.digitalocean.com |
| pvc-9ca7bd72-4ff1-4a65-95b7-785bfa2ad52d | takserver | volsync-volume-2b88c0eca294-src | Bound | 10Gi | Delete | dobs.csi.digitalocean.com |
| pvc-9cd36130-fc2c-4b81-a5ea-a0e6644758d0 | openremote | volsync-openremote-database-src | Bound | 10Gi | Delete | dobs.csi.digitalocean.com |
| pvc-a5c34ea9-57a7-4c94-b833-910084cea074 | takserver | volsync-volume-31bf7f4ddcf1-src | Bound | 1Gi | Delete | dobs.csi.digitalocean.com |
| pvc-a62ab80a-e5dd-4cc0-9563-c44bdb6994a5 | karakeep | data-pvc | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-adc6a920-67a3-4e4e-a065-6157ec615a46 | onetak | volsync-src-volume-5503f74cbdce-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-ae249e6b-f178-4b20-a01c-0673e11772ef | onetak | volsync-volume-adf3fcd472a7-src | Bound | 2Gi | Delete | dobs.csi.digitalocean.com |
| pvc-b09aed10-ec54-4cf8-81b2-ffd5256cd192 | onetak | volsync-src-volume-e0dfcd35f5a7-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-b9f71896-bd1c-4146-9603-48c4636ebb2d | forgejo | volsync-src-forgejo-data-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-bb4c8bba-51b6-4505-bf14-8886a072a9de | onetak | tileserver-tiles | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-c020addb-a242-4447-a9fc-1a7cf589a163 | takml | volsync-volume-45a600854340-src | Bound | 2Gi | Delete | dobs.csi.digitalocean.com |
| pvc-c6fb4587-04cf-4d59-b89e-7f0c8858be90 | onetak | volsync-src-volume-adf3fcd472a7-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-c72ea155-dab3-42e9-acb2-8d17da843bf5 | nats | volsync-src-volume-cedf723508b6-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-c73c3951-ab7e-4603-b663-89c20c46b0f8 | onetak | tile38-data | Bound | 2Gi | Retain | dobs.csi.digitalocean.com |
| pvc-cc752a8e-1d96-45b0-b9e2-0817df61c510 | takml | takml-server-jar | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d14388eb-7680-483d-8198-447151aa3d14 | takserver | ldap-config-tak-ldap-0 | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d33d71c0-fd78-4b68-b224-36c8d145bb01 | onetak | volsync-src-volume-cafdaa0bfb4a-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d632b090-5e89-4a75-9563-c58580ba155b | vaultwarden | volsync-src-vaultwarden-data-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d667ff1f-eaea-4fac-bb6f-b2e8cadabdd8 | openremote | storage | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d6ce1d78-1f9c-4c90-883c-dd9e56e03fb3 | nats | volsync-src-volume-bf2e7be6c2ff-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-d94bfe96-233c-4c41-af0e-4464028ee847 | takml | volsync-src-volume-45a600854340-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-de870419-f658-4b80-8f46-5c13991cf6c0 | takserver | ldap-data-tak-ldap-0 | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-df418431-2954-4156-b558-2a29d80400c5 | takserver | volsync-src-volume-b5898fcc79f1-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-df74a12b-46fc-4059-897e-f5e909a266db | nats | nats-js-nats-0 | Bound | 20Gi | Retain | dobs.csi.digitalocean.com |
| pvc-e4149799-f292-46a0-bb34-7d8342053abb | monitoring | volsync-src-volume-0a77d3a320c8-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-edf2657a-a4c1-492f-a99f-af1392535249 | openremote | database | Bound | 10Gi | Retain | dobs.csi.digitalocean.com |
| pvc-ee0b5c94-1ed9-41e5-8162-9b9ed3f27754 | openremote | volsync-src-openremote-storage-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-f131f9dc-01cd-4552-8c48-3aeae50f45a1 | nats | volsync-volume-cedf723508b6-src | Bound | 20Gi | Delete | dobs.csi.digitalocean.com |
| pvc-f49f2301-4c96-40ea-9db9-dd52599d0765 | onetak | volsync-src-volume-e39c1f238e64-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-f6937aaf-b3ac-4bb2-8bfc-eaa17a95570e | n8n | volsync-src-volume-b98c04b6228d-cache | Bound | 1Gi | Retain | dobs.csi.digitalocean.com |
| pvc-f6e10599-4afd-4a86-b42a-fcf26fec6345 | hermes | onemind-hermes-data | Bound | 100Gi | Retain | dobs.csi.digitalocean.com |
| pvc-f7c31b5b-3039-4ae1-b846-f3b0eeb53d12 | ntfy | volsync-ntfy-data-src | Bound | 2Gi | Delete | dobs.csi.digitalocean.com |
| pvc-f9799980-c519-499c-b1c5-92a20b9e29e4 | onetak | webodm-db-data | Bound | 5Gi | Retain | dobs.csi.digitalocean.com |

## Operator-managed resources and backup records (211)

| API resource | Namespace | Name | Owner | Paused or suspended | Last sync, completion, or phase |
| --- | --- | --- | --- | --- | --- |
| alertmanagers.monitoring.coreos.com | monitoring | monitoring-kube-prometheus-alertmanager |  | False |  |
| backups.postgresql.cnpg.io | onemind-data | credential-check-20261009 |  |  | 2026-10-09T10:23:52Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261008232011 | ScheduledBackup/onemind-data-daily |  | 2026-10-08T23:24:52Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261009060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-09T06:00:22Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261010060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-10T06:00:22Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261011060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-11T06:00:17Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261012060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-12T06:00:16Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261013060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-13T06:00:16Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261014060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-14T06:00:16Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261015060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-15T06:00:14Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261016060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-16T06:00:15Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261017060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-17T06:00:15Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261018060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-18T06:00:26Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261019060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-19T06:00:13Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261020060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-20T06:00:12Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261021060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-21T06:00:11Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261022060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-22T06:00:31Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261023060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-23T06:00:34Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261024060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-24T06:01:03Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261025060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-25T06:02:20Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261026060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-26T06:00:36Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261027060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-27T06:04:51Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261028060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-28T06:03:14Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261029060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-29T06:01:36Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261030060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-30T06:01:34Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261031060000 | ScheduledBackup/onemind-data-daily |  | 2026-10-31T06:01:33Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261101060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-01T06:00:22Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261102060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-02T06:00:19Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261103060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-03T06:00:21Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261104060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-04T06:00:19Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261105060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-05T06:00:19Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261106060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-06T06:00:20Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261107060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-07T06:00:23Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261109060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-09T06:07:18Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261110060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-10T06:05:13Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261111060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-11T06:04:42Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261112060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-12T06:04:51Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261113060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-13T06:07:44Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261114060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-14T06:03:20Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261115060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-15T06:03:44Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261116060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-16T06:04:05Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261117060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-17T06:02:33Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261118060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-18T06:02:43Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261119060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-19T06:02:21Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261120060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-20T06:02:38Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261121060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-21T06:02:44Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261122060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-22T06:02:25Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261123060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-23T06:02:08Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261124060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-24T06:02:17Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261125060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-25T06:02:11Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261126060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-26T06:02:17Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261127060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-27T06:02:12Z |
| backups.postgresql.cnpg.io | onemind-data | onemind-data-daily-20261128060000 | ScheduledBackup/onemind-data-daily |  | 2026-11-28T06:02:27Z |
| backups.postgresql.cnpg.io | onemind-data | post-pg17-20261108 |  |  | 2026-11-08T18:03:31Z |
| backups.postgresql.cnpg.io | onemind-data | sprint-pre-replica-recovery-20261024 |  |  | 2026-10-24T10:20:53Z |
| backups.postgresql.cnpg.io | onemind-data | stac-repair-preflight-20261025 |  |  | 2026-10-25T17:53:28Z |
| backups.postgresql.cnpg.io | onemind-data | stac-sync-preflight-20261028 |  |  | 2026-10-28T03:48:31Z |
| backups.velero.io | velero | pre-nodes-down-20261116-p4zm7 |  |  | 2026-11-17T01:13:22Z |
| backups.velero.io | velero | velero-onemind-platform-20261030060028 |  |  | 2026-10-30T06:00:33Z |
| backups.velero.io | velero | velero-onemind-platform-20261031060029 |  |  | 2026-10-31T06:00:34Z |
| backups.velero.io | velero | velero-onemind-platform-20261101060030 |  |  | 2026-11-01T06:00:36Z |
| backups.velero.io | velero | velero-onemind-platform-20261102060031 |  |  | 2026-11-02T06:00:36Z |
| backups.velero.io | velero | velero-onemind-platform-20261103060032 |  |  | 2026-11-03T06:00:36Z |
| backups.velero.io | velero | velero-onemind-platform-20261104060033 |  |  | 2026-11-04T06:00:38Z |
| backups.velero.io | velero | velero-onemind-platform-20261105060035 |  |  | 2026-11-05T06:00:40Z |
| backups.velero.io | velero | velero-onemind-platform-20261106060036 |  |  | 2026-11-06T06:00:40Z |
| backups.velero.io | velero | velero-onemind-platform-20261107060037 |  |  | 2026-11-07T06:00:42Z |
| backups.velero.io | velero | velero-onemind-platform-20261108060038 |  |  | 2026-11-08T06:00:42Z |
| backups.velero.io | velero | velero-onemind-platform-20261109060024 |  |  | 2026-11-09T06:00:48Z |
| backups.velero.io | velero | velero-onemind-platform-20261110060026 |  |  | 2026-11-10T06:00:46Z |
| backups.velero.io | velero | velero-onemind-platform-20261111060027 |  |  | 2026-11-11T06:00:49Z |
| backups.velero.io | velero | velero-onemind-platform-20261112060028 |  |  | 2026-11-12T06:00:56Z |
| backups.velero.io | velero | velero-onemind-platform-20261113060030 |  |  | 2026-11-13T06:00:51Z |
| backups.velero.io | velero | velero-onemind-platform-20261114060031 |  |  | 2026-11-14T06:00:51Z |
| backups.velero.io | velero | velero-onemind-platform-20261115060032 |  |  | 2026-11-15T06:00:50Z |
| backups.velero.io | velero | velero-onemind-platform-20261116060033 |  |  | 2026-11-16T06:00:57Z |
| backups.velero.io | velero | velero-onemind-platform-20261117060035 |  |  | 2026-11-17T06:00:51Z |
| backups.velero.io | velero | velero-onemind-platform-20261118060036 |  |  | 2026-11-18T06:00:55Z |
| backups.velero.io | velero | velero-onemind-platform-20261119060037 |  |  | 2026-11-19T06:00:54Z |
| backups.velero.io | velero | velero-onemind-platform-20261120060038 |  |  | 2026-11-20T06:00:56Z |
| backups.velero.io | velero | velero-onemind-platform-20261121060039 |  |  | 2026-11-21T06:00:55Z |
| backups.velero.io | velero | velero-onemind-platform-20261122060040 |  |  | 2026-11-22T06:00:57Z |
| backups.velero.io | velero | velero-onemind-platform-20261123060001 |  |  | 2026-11-23T06:00:18Z |
| backups.velero.io | velero | velero-onemind-platform-20261124060003 |  |  | 2026-11-24T06:00:18Z |
| backups.velero.io | velero | velero-onemind-platform-20261125060004 |  |  | 2026-11-25T06:00:19Z |
| backups.velero.io | velero | velero-onemind-platform-20261126060005 |  |  | 2026-11-26T06:00:22Z |
| backups.velero.io | velero | velero-onemind-platform-20261127060006 |  |  | 2026-11-27T06:00:23Z |
| backups.velero.io | velero | velero-onemind-platform-20261128060008 |  |  | 2026-11-28T06:00:28Z |
| backups.velero.io | velero | velero-onemind-platform-manual-agent21 |  |  | 2026-11-08T06:03:55Z |
| clickhouseinstallations.clickhouse.altinity.com | clickhouse | onemind |  |  |  |
| clusters.postgresql.cnpg.io | onemind-data | onemind-data |  |  | Cluster in healthy state |
| keyvalues.jetstream.nats.io | nats | kv-agent-caps |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-agent-config |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-agent-registry |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-device-registry |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-exec-approvals |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-feed-control |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-fleet-state |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-geofences |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-mission-state |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-node-registry |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-om-config |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-om-meta-dedup |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-om-schema |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-om-ui-projections |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-overwatch-intercept |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-overwatch-state |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-overwatch-video |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-projects |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-sys-health |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-task-index |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-task-notify |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-webhook-registry |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-world-state |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-zeus-context |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-zeus-focus |  |  |  |
| keyvalues.jetstream.nats.io | nats | kv-zeus-presence |  |  |  |
| prometheuses.monitoring.coreos.com | monitoring | monitoring-kube-prometheus-prometheus |  | False |  |
| proxygroups.tailscale.com |  | egress |  |  |  |
| proxygroups.tailscale.com |  | ingress |  |  |  |
| replicationsources.volsync.backube | clickhouse | volume-ab4fbd87295d |  | True | 2026-11-16T00:41:12Z |
| replicationsources.volsync.backube | forgejo | forgejo-data |  | True | 2026-11-16T15:20:30Z |
| replicationsources.volsync.backube | hermes | onemind-hermes-data |  |  | 2026-11-28T01:29:44Z |
| replicationsources.volsync.backube | home-assistant | home-assistant-config |  | True | 2026-11-16T14:20:18Z |
| replicationsources.volsync.backube | karakeep | karakeep-data |  | True | 2026-11-16T12:40:17Z |
| replicationsources.volsync.backube | karakeep | karakeep-meilisearch |  | True | 2026-11-16T13:00:17Z |
| replicationsources.volsync.backube | monitoring | volume-0a77d3a320c8 |  | True | 2026-11-16T02:21:37Z |
| replicationsources.volsync.backube | n8n | volume-b98c04b6228d |  | True | 2026-11-16T03:20:15Z |
| replicationsources.volsync.backube | nats | volume-bf2e7be6c2ff |  | True | 2026-11-16T04:20:22Z |
| replicationsources.volsync.backube | nats | volume-cedf723508b6 |  | True | 2026-11-16T03:40:26Z |
| replicationsources.volsync.backube | nats | volume-f49adedad17d |  | True | 2026-11-16T04:00:22Z |
| replicationsources.volsync.backube | ntfy | ntfy-data |  | True | 2026-11-16T14:50:17Z |
| replicationsources.volsync.backube | onetak | volume-5503f74cbdce |  | True | 2026-11-16T04:40:20Z |
| replicationsources.volsync.backube | onetak | volume-adf3fcd472a7 |  | True | 2026-11-16T06:40:16Z |
| replicationsources.volsync.backube | onetak | volume-cafdaa0bfb4a |  | True | 2026-11-16T08:00:19Z |
| replicationsources.volsync.backube | onetak | volume-e0dfcd35f5a7 |  | True | 2026-11-16T07:40:20Z |
| replicationsources.volsync.backube | onetak | volume-e39c1f238e64 |  | True | 2026-11-16T07:00:17Z |
| replicationsources.volsync.backube | openremote | openremote-database |  | True | 2026-11-16T15:10:22Z |
| replicationsources.volsync.backube | openremote | openremote-storage |  | True | 2026-11-16T15:30:22Z |
| replicationsources.volsync.backube | takml | volume-0800db843c3a |  | True | 2026-11-16T09:20:16Z |
| replicationsources.volsync.backube | takml | volume-45a600854340 |  | True | 2026-11-16T09:00:17Z |
| replicationsources.volsync.backube | takserver | volume-2b88c0eca294 |  | True | 2026-11-16T11:00:19Z |
| replicationsources.volsync.backube | takserver | volume-31bf7f4ddcf1 |  | True | 2026-11-16T10:00:20Z |
| replicationsources.volsync.backube | takserver | volume-b5898fcc79f1 |  | True | 2026-11-16T10:40:19Z |
| replicationsources.volsync.backube | takserver | volume-ca153ea90369 |  | True | 2026-11-16T10:20:19Z |
| replicationsources.volsync.backube | takserver | volume-cccc1afaa021 |  | True | 2026-11-16T09:40:20Z |
| replicationsources.volsync.backube | vaultwarden | vaultwarden-data |  | True | 2026-11-16T13:40:15Z |
| scheduledbackups.postgresql.cnpg.io | onemind-data | onemind-data-daily |  |  |  |
| schedules.velero.io | velero | velero-onemind-platform |  |  | Enabled |
| streams.jetstream.nats.io | nats | agents |  |  |  |
| streams.jetstream.nats.io | nats | cmd |  |  |  |
| streams.jetstream.nats.io | nats | cot |  |  |  |
| streams.jetstream.nats.io | nats | env |  |  |  |
| streams.jetstream.nats.io | nats | evt |  |  |  |
| streams.jetstream.nats.io | nats | geo |  |  |  |
| streams.jetstream.nats.io | nats | intel |  |  |  |
| streams.jetstream.nats.io | nats | mission |  |  |  |
| streams.jetstream.nats.io | nats | saas |  |  |  |
| streams.jetstream.nats.io | nats | sys |  |  |  |
| streams.jetstream.nats.io | nats | tel |  |  |  |
| streams.jetstream.nats.io | nats | voice |  |  |  |
| streams.jetstream.nats.io | nats | world |  |  |  |
| streams.jetstream.nats.io | nats | zeus |  |  |  |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-03e15a31-4027-4a20-8e8a-26099458fb4e |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-0ee4f221-f13c-4a37-a1db-173dedc9e1d5 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-1f437e79-26f9-4a74-b094-321636d373ee |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-2f1e74b7-14e9-4654-a8b6-5b0c0474b4eb |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-328b8adf-47c9-4f8c-bbf3-c9ed6c714730 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-476bdeea-e7fb-46de-a783-9127da0fd548 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-54335773-75df-44a1-88c4-c5e324801024 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-6d4c8599-48ec-42a0-b983-a92354f0dd40 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-703d5085-75d9-43cd-a5e1-fdb32a362e65 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-74624e63-bd45-4e31-8f31-1e903e490625 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-7ae7160c-8042-4ec5-9c8a-03db833660ac |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-8d589933-ea27-4b76-9108-a919edececfc |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-91a55f4c-eee5-4850-a655-c96a6db1eb28 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-9304009b-1231-472d-82ec-f41df97d1d69 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-94c377c7-db6b-4c8c-8bc5-c409d87129f6 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-aa7a90f8-af60-48e8-a389-60dc53da9538 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-ac76ef16-66d7-4e6d-adb4-e409ae8998e6 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-bf2712e9-0ab9-4732-adc9-644d1f6d672b |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-c2ccf3c9-e989-4db9-afa1-1c7409b6e43c |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-c8e5d5ee-1332-4d19-8a39-ece7e22250d8 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-c930eb60-c1c1-4c08-98ea-950f3a4a0c57 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-d9cfe736-b374-493c-9ead-69cbdb642ded |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-ecf31fcd-0501-40f2-982f-457d149061a4 |  |  | True |
| volumesnapshotcontents.snapshot.storage.k8s.io |  | snapcontent-f8f10ccf-924d-4f24-8d1f-be8c74391a88 |  |  | True |
| volumesnapshots.snapshot.storage.k8s.io | clickhouse | volsync-volume-ab4fbd87295d-src | ReplicationSource/volume-ab4fbd87295d |  | True |
| volumesnapshots.snapshot.storage.k8s.io | home-assistant | volsync-home-assistant-config-src | ReplicationSource/home-assistant-config |  | True |
| volumesnapshots.snapshot.storage.k8s.io | karakeep | volsync-karakeep-data-src | ReplicationSource/karakeep-data |  | True |
| volumesnapshots.snapshot.storage.k8s.io | karakeep | volsync-karakeep-meilisearch-src | ReplicationSource/karakeep-meilisearch |  | True |
| volumesnapshots.snapshot.storage.k8s.io | n8n | volsync-volume-b98c04b6228d-src | ReplicationSource/volume-b98c04b6228d |  | True |
| volumesnapshots.snapshot.storage.k8s.io | nats | volsync-volume-bf2e7be6c2ff-src | ReplicationSource/volume-bf2e7be6c2ff |  | True |
| volumesnapshots.snapshot.storage.k8s.io | nats | volsync-volume-cedf723508b6-src | ReplicationSource/volume-cedf723508b6 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | nats | volsync-volume-f49adedad17d-src | ReplicationSource/volume-f49adedad17d |  | True |
| volumesnapshots.snapshot.storage.k8s.io | ntfy | volsync-ntfy-data-src | ReplicationSource/ntfy-data |  | True |
| volumesnapshots.snapshot.storage.k8s.io | onetak | volsync-volume-5503f74cbdce-src | ReplicationSource/volume-5503f74cbdce |  | True |
| volumesnapshots.snapshot.storage.k8s.io | onetak | volsync-volume-adf3fcd472a7-src | ReplicationSource/volume-adf3fcd472a7 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | onetak | volsync-volume-cafdaa0bfb4a-src | ReplicationSource/volume-cafdaa0bfb4a |  | True |
| volumesnapshots.snapshot.storage.k8s.io | onetak | volsync-volume-e0dfcd35f5a7-src | ReplicationSource/volume-e0dfcd35f5a7 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | onetak | volsync-volume-e39c1f238e64-src | ReplicationSource/volume-e39c1f238e64 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | openremote | volsync-openremote-database-src | ReplicationSource/openremote-database |  | True |
| volumesnapshots.snapshot.storage.k8s.io | openremote | volsync-openremote-storage-src | ReplicationSource/openremote-storage |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takml | volsync-volume-0800db843c3a-src | ReplicationSource/volume-0800db843c3a |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takml | volsync-volume-45a600854340-src | ReplicationSource/volume-45a600854340 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takserver | volsync-volume-2b88c0eca294-src | ReplicationSource/volume-2b88c0eca294 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takserver | volsync-volume-31bf7f4ddcf1-src | ReplicationSource/volume-31bf7f4ddcf1 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takserver | volsync-volume-b5898fcc79f1-src | ReplicationSource/volume-b5898fcc79f1 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takserver | volsync-volume-ca153ea90369-src | ReplicationSource/volume-ca153ea90369 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | takserver | volsync-volume-cccc1afaa021-src | ReplicationSource/volume-cccc1afaa021 |  | True |
| volumesnapshots.snapshot.storage.k8s.io | vaultwarden | volsync-vaultwarden-data-src | ReplicationSource/vaultwarden-data |  | True |

## Argo CD deployment source references (84)

| Namespace | Application | Repository | Path | Chart | Target revision |
| --- | --- | --- | --- | --- | --- |
| argocd | app-of-apps | github.com/onemindos/omos.git | platform/argocd |  | main |
| argocd | ecosystem-barman | cloudnative-pg.github.io/charts |  | plugin-barman-cloud | 0.8.1 |
| argocd | ecosystem-barman | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-cnpg | cloudnative-pg.github.io/charts |  | cloudnative-pg | 0.29.1 |
| argocd | ecosystem-cnpg | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-falco | falcosecurity.github.io/charts |  | falco | 9.2.0 |
| argocd | ecosystem-falco | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-kyverno | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-kyverno | kyverno.github.io/kyverno |  | kyverno | 3.9.1 |
| argocd | ecosystem-langfuse | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-langfuse | langfuse.github.io/langfuse-k8s |  | langfuse | 2.2.3 |
| argocd | ecosystem-onemind-core | github.com/onemindos/omos.git | platform/ecosystem/charts/onemind-core |  | main |
| argocd | ecosystem-opencost | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-opencost | opencost.github.io/opencost-helm-chart |  | opencost | 2.5.32 |
| argocd | ecosystem-openfga | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-openfga | openfga.github.io/helm-charts |  | openfga | 0.3.16 |
| argocd | ecosystem-trivy-operator | aquasecurity.github.io/helm-charts |  | trivy-operator | 0.37.0 |
| argocd | ecosystem-trivy-operator | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-velero | github.com/onemindos/omos.git |  |  | main |
| argocd | ecosystem-velero | vmware-tanzu.github.io/helm-charts |  | velero | 12.2.1 |
| argocd | edge-cert-manager | charts.jetstack.io |  | cert-manager | v1.20.3 |
| argocd | edge-cert-manager | github.com/onemindos/omos.git |  |  | main |
| argocd | edge-ingress-nginx | github.com/onemindos/omos.git |  |  | main |
| argocd | edge-ingress-nginx | kubernetes.github.io/ingress-nginx |  | ingress-nginx | 4.15.1 |
| argocd | edge-nack | github.com/onemindos/omos.git |  |  | main |
| argocd | edge-nack | nats-io.github.io/k8s/helm/charts |  | nack | 0.34.0 |
| argocd | edge-tailscale-operator | github.com/onemindos/omos.git |  |  | main |
| argocd | edge-tailscale-operator | pkgs.tailscale.com/helmcharts |  | tailscale-operator | 1.98.4 |
| argocd | monitoring-kube-prometheus-stack | github.com/onemindos/omos.git |  |  | main |
| argocd | monitoring-kube-prometheus-stack | prometheus-community.github.io/helm-charts |  | kube-prometheus-stack | 87.16.1 |
| argocd | monitoring-loki | github.com/onemindos/omos.git |  |  | main |
| argocd | monitoring-loki | grafana.github.io/helm-charts |  | loki | 7.0.0 |
| argocd | monitoring-otel-collector | github.com/onemindos/omos.git |  |  | main |
| argocd | monitoring-otel-collector | open-telemetry.github.io/opentelemetry-helm-charts |  | opentelemetry-collector | 0.165.0 |
| argocd | platform-agent-fabric | github.com/onemindos/omos.git | platform/hermes/agent-fabric |  | main |
| argocd | platform-argocd | argoproj.github.io/argo-helm |  | argo-cd | 10.1.2 |
| argocd | platform-argocd | github.com/onemindos/omos.git |  |  | main |
| argocd | platform-auth-helm | charts.goauthentik.io |  | authentik | 2026.8.2 |
| argocd | platform-auth-infra | github.com/onemindos/omos.git | platform/auth |  | main |
| argocd | platform-backstage | github.com/onemindos/omos.git | platform/backstage |  | main |
| argocd | platform-backups | github.com/onemindos/omos.git | platform/backups |  | main |
| argocd | platform-clickhouse-operator | docs.altinity.com/clickhouse-operator/ |  | altinity-clickhouse-operator | 0.27.3 |
| argocd | platform-cloudtak | github.com/onemindos/omos.git | platform/cloudtak |  | main |
| argocd | platform-core | github.com/onemindos/omos.git | platform/core |  | main |
| argocd | platform-ecosystem-applications | github.com/onemindos/omos.git | platform/ecosystem/applications |  | main |
| argocd | platform-ecosystem-foundation | github.com/onemindos/omos.git | platform/ecosystem/foundation-applications |  | main |
| argocd | platform-ecosystem-resources | github.com/onemindos/omos.git | platform/ecosystem/resources |  | main |
| argocd | platform-fedhub | github.com/onemindos/omos.git | platform/takserver/fedhub |  | main |
| argocd | platform-forgejo | github.com/onemindos/omos.git | platform/forgejo |  | main |
| argocd | platform-gatus | github.com/onemindos/omos.git | platform/gatus |  | main |
| argocd | platform-hermes-base | github.com/onemindos/omos.git | platform/hermes/base |  | main |
| argocd | platform-home-assistant | github.com/onemindos/omos.git | platform/home-assistant |  | main |
| argocd | platform-karakeep | github.com/onemindos/omos.git | platform/karakeep |  | main |
| argocd | platform-kube | github.com/onemindos/omos.git | platform/kube |  | main |
| argocd | platform-metrics-server | github.com/onemindos/omos.git | platform/metrics-server |  | main |
| argocd | platform-monitoring | github.com/onemindos/omos.git | platform/monitoring |  | main |
| argocd | platform-n8n | github.com/onemindos/omos.git | platform/n8n |  | main |
| argocd | platform-nats | github.com/onemindos/omos.git | platform/nats |  | main |
| argocd | platform-nats-streams | github.com/onemindos/omos.git | platform/nats/streams |  | main |
| argocd | platform-nats-tools | github.com/onemindos/omos.git | platform/nats-tools |  | main |
| argocd | platform-ntfy | github.com/onemindos/omos.git | platform/ntfy |  | main |
| argocd | platform-observability | github.com/onemindos/omos.git | platform/data/clickhouse |  | main |
| argocd | platform-omos | github.com/onemindos/omos.git | platform/omos |  | main |
| argocd | platform-omos-entity | github.com/onemindos/omos.git | platform/omos/entity |  | main |
| argocd | platform-onemind-hermes | github.com/onemindos/omos.git | platform/hermes/onemind-hermes |  | main |
| argocd | platform-onemind-mcp | github.com/onemindos/omos.git | platform/hermes/mcp |  | main |
| argocd | platform-onetak | github.com/onemindos/omos.git | platform/onetak |  | main |
| argocd | platform-openremote | github.com/onemindos/omos.git | platform/openremote |  | main |
| argocd | platform-ops | github.com/onemindos/omos.git | platform/ops |  | main |
| argocd | platform-policy | github.com/onemindos/omos.git | platform/policy |  | main |
| argocd | platform-redpanda-connect | github.com/onemindos/omos.git | platform/data/redpanda-connect |  | main |
| argocd | platform-security | github.com/onemindos/omos.git | platform/security |  | main |
| argocd | platform-stac | github.com/onemindos/omos.git | platform/stac |  | main |
| argocd | platform-stac-validation | github.com/onemindos/omos.git | platform/stac-validation |  | main |
| argocd | platform-takml | github.com/onemindos/omos.git | platform/takml |  | main |
| argocd | platform-takserver | github.com/onemindos/omos.git | platform/takserver/deploy |  | main |
| argocd | platform-takserver-tak-client | github.com/onemindos/omos.git | platform/takserver/tak-client |  | main |
| argocd | platform-thingsboard | github.com/onemindos/omos.git | platform/thingsboard |  | main |
| argocd | platform-tool-gateway | cr.agentgateway.dev/charts |  | agentgateway-standalone | v1.7.0 |
| argocd | platform-tool-gateway | github.com/onemindos/omos.git |  |  | main |
| argocd | platform-tool-gateway | github.com/onemindos/omos.git | platform/tool-gateway/manifests |  | main |
| argocd | platform-vaultwarden | github.com/onemindos/omos.git | platform/vaultwarden |  | main |
| argocd | platform-volsync | backube.github.io/helm-charts/ |  | volsync | 0.16.0 |
| argocd | platform-volume-backups | github.com/onemindos/omos.git | platform/backups/volsync |  | main |

## Live recheck and additional dependencies

Follow-up captured 2026-11-28T03:23:53-05:00. Across the original queried API types, only Pod and Job identities changed since the first capture. The exact workload-controller, service, ingress, Argo Application, and volume-claim identity sets matched. Node hostnames are excluded. The named node pools were read from the DigitalOcean cluster API; this is not an account-wide DigitalOcean asset inventory.

## Recheck scope (26)

| API resource | Observed objects |
| --- | --- |
| accounts.jetstream.nats.io | 0 |
| apiservices.apiregistration.k8s.io | 57 |
| backupstoragelocations.velero.io | 1 |
| certificates.cert-manager.io | 4 |
| clusterissuers.cert-manager.io | 0 |
| consumers.jetstream.nats.io | 0 |
| csidrivers.storage.k8s.io | 1 |
| databaseroles.postgresql.cnpg.io | 0 |
| databases.postgresql.cnpg.io | 9 |
| dnsconfigs.tailscale.com | 0 |
| horizontalpodautoscalers.autoscaling | 0 |
| ingressclasses.networking.k8s.io | 2 |
| issuers.cert-manager.io | 3 |
| networkpolicies.networking.k8s.io | 128 |
| nodes | 1 |
| poddisruptionbudgets.policy | 19 |
| podtemplates | 0 |
| proxyclasses.tailscale.com | 1 |
| proxygrouppolicies.tailscale.com | 0 |
| publications.postgresql.cnpg.io | 0 |
| restores.velero.io | 0 |
| storageclasses.storage.k8s.io | 4 |
| subscriptions.postgresql.cnpg.io | 0 |
| tailnets.tailscale.com | 0 |
| volumesnapshotclasses.snapshot.storage.k8s.io | 2 |
| volumesnapshotlocations.velero.io | 0 |

## Additional deployment dependencies (231)

| API resource | Namespace | Name |
| --- | --- | --- |
| apiservices.apiregistration.k8s.io |  | v1. |
| apiservices.apiregistration.k8s.io |  | v1.acme.cert-manager.io |
| apiservices.apiregistration.k8s.io |  | v1.admissionregistration.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.apiextensions.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.apps |
| apiservices.apiregistration.k8s.io |  | v1.authentication.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.authorization.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.autoscaling |
| apiservices.apiregistration.k8s.io |  | v1.barmancloud.cnpg.io |
| apiservices.apiregistration.k8s.io |  | v1.batch |
| apiservices.apiregistration.k8s.io |  | v1.cert-manager.io |
| apiservices.apiregistration.k8s.io |  | v1.certificates.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.clickhouse-keeper.altinity.com |
| apiservices.apiregistration.k8s.io |  | v1.clickhouse.altinity.com |
| apiservices.apiregistration.k8s.io |  | v1.coordination.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.discovery.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.events.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.flowcontrol.apiserver.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.gateway.networking.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v1.monitoring.coreos.com |
| apiservices.apiregistration.k8s.io |  | v1.networking.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.node.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.onepassword.com |
| apiservices.apiregistration.k8s.io |  | v1.policies.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v1.policy |
| apiservices.apiregistration.k8s.io |  | v1.postgresql.cnpg.io |
| apiservices.apiregistration.k8s.io |  | v1.rbac.authorization.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.reports.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v1.resource.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.scheduling.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.snapshot.storage.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.storage.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1.velero.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.aquasecurity.github.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.argoproj.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.bitnami.com |
| apiservices.apiregistration.k8s.io |  | v1alpha1.dataplane-operator.doks.digitalocean.com |
| apiservices.apiregistration.k8s.io |  | v1alpha1.externaldns.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.monitoring.coreos.com |
| apiservices.apiregistration.k8s.io |  | v1alpha1.policies.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.readiness.node.x-k8s.io |
| apiservices.apiregistration.k8s.io |  | v1alpha1.tailscale.com |
| apiservices.apiregistration.k8s.io |  | v1alpha1.volsync.backube |
| apiservices.apiregistration.k8s.io |  | v1alpha2.gateway.networking.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1alpha2.wgpolicyk8s.io |
| apiservices.apiregistration.k8s.io |  | v1beta1.gateway.networking.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1beta1.metrics.k8s.io |
| apiservices.apiregistration.k8s.io |  | v1beta1.policies.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v1beta2.jetstream.nats.io |
| apiservices.apiregistration.k8s.io |  | v2.autoscaling |
| apiservices.apiregistration.k8s.io |  | v2.cilium.io |
| apiservices.apiregistration.k8s.io |  | v2.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v2alpha1.cilium.io |
| apiservices.apiregistration.k8s.io |  | v2alpha1.kyverno.io |
| apiservices.apiregistration.k8s.io |  | v2alpha1.velero.io |
| apiservices.apiregistration.k8s.io |  | v2beta1.kyverno.io |
| backupstoragelocations.velero.io | velero | default |
| certificates.cert-manager.io | cnpg-system | barman-cloud-client |
| certificates.cert-manager.io | cnpg-system | barman-cloud-server |
| certificates.cert-manager.io | nats | nats-ca |
| certificates.cert-manager.io | nats | nats-server-tls |
| csidrivers.storage.k8s.io |  | dobs.csi.digitalocean.com |
| databases.postgresql.cnpg.io | onemind-data | onemind-authentik |
| databases.postgresql.cnpg.io | onemind-data | onemind-cloudtak |
| databases.postgresql.cnpg.io | onemind-data | onemind-langfuse |
| databases.postgresql.cnpg.io | onemind-data | onemind-n8n |
| databases.postgresql.cnpg.io | onemind-data | onemind-onemind |
| databases.postgresql.cnpg.io | onemind-data | onemind-openfga |
| databases.postgresql.cnpg.io | onemind-data | onemind-stac |
| databases.postgresql.cnpg.io | onemind-data | onemind-takml |
| databases.postgresql.cnpg.io | onemind-data | onemind-thingsboard |
| ingressclasses.networking.k8s.io |  | nginx |
| ingressclasses.networking.k8s.io |  | tailscale |
| issuers.cert-manager.io | cnpg-system | barman-plugin-barman-cloud-selfsigned-issuer |
| issuers.cert-manager.io | nats | nats-ca-issuer |
| issuers.cert-manager.io | nats | nats-selfsigned |
| networkpolicies.networking.k8s.io | agent-fabric | agent-console-npm-egress |
| networkpolicies.networking.k8s.io | agent-fabric | allow-dns-and-nats-egress |
| networkpolicies.networking.k8s.io | agent-fabric | allow-tailnet-ingress |
| networkpolicies.networking.k8s.io | agent-fabric | default-deny |
| networkpolicies.networking.k8s.io | agent-fabric | gate-outpost |
| networkpolicies.networking.k8s.io | argocd | argocd-application-controller |
| networkpolicies.networking.k8s.io | argocd | argocd-notifications-controller |
| networkpolicies.networking.k8s.io | argocd | argocd-redis |
| networkpolicies.networking.k8s.io | argocd | argocd-repo-server |
| networkpolicies.networking.k8s.io | argocd | argocd-server |
| networkpolicies.networking.k8s.io | auth | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | backstage | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | backstage | portal-redirect |
| networkpolicies.networking.k8s.io | backstage | postgres-ingress |
| networkpolicies.networking.k8s.io | clickhouse | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | cloudtak | allow-dns |
| networkpolicies.networking.k8s.io | cloudtak | api |
| networkpolicies.networking.k8s.io | cloudtak | default-deny |
| networkpolicies.networking.k8s.io | cloudtak | events |
| networkpolicies.networking.k8s.io | cloudtak | retention |
| networkpolicies.networking.k8s.io | cloudtak | tiles |
| networkpolicies.networking.k8s.io | feeds | redpanda-connect-no-ingress |
| networkpolicies.networking.k8s.io | forgejo | default-deny |
| networkpolicies.networking.k8s.io | forgejo | dns |
| networkpolicies.networking.k8s.io | forgejo | forgejo |
| networkpolicies.networking.k8s.io | forgejo | volume-backup |
| networkpolicies.networking.k8s.io | gatus | gate-outpost |
| networkpolicies.networking.k8s.io | gatus | gatus-ingress |
| networkpolicies.networking.k8s.io | github-runner | build-runner-network |
| networkpolicies.networking.k8s.io | github-runner | hermes-runner-network |
| networkpolicies.networking.k8s.io | headlamp | default-deny-ingress |
| networkpolicies.networking.k8s.io | headlamp | gate-outpost |
| networkpolicies.networking.k8s.io | headlamp | headlamp-from-gate |
| networkpolicies.networking.k8s.io | headlamp | headlamp-from-portal |
| networkpolicies.networking.k8s.io | hermes | onemind-hermes |
| networkpolicies.networking.k8s.io | hermes | onemind-mcp |
| networkpolicies.networking.k8s.io | hermes | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | home-assistant | default-deny |
| networkpolicies.networking.k8s.io | home-assistant | dns |
| networkpolicies.networking.k8s.io | home-assistant | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | home-assistant | web |
| networkpolicies.networking.k8s.io | karakeep | chrome |
| networkpolicies.networking.k8s.io | karakeep | default-deny |
| networkpolicies.networking.k8s.io | karakeep | dns |
| networkpolicies.networking.k8s.io | karakeep | meilisearch |
| networkpolicies.networking.k8s.io | karakeep | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | karakeep | public-web-fetch |
| networkpolicies.networking.k8s.io | karakeep | web |
| networkpolicies.networking.k8s.io | kube-system | gate-outpost |
| networkpolicies.networking.k8s.io | langfuse | langfuse-web-clients |
| networkpolicies.networking.k8s.io | monitoring | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | n8n | default-deny |
| networkpolicies.networking.k8s.io | n8n | n8n-network |
| networkpolicies.networking.k8s.io | n8n | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | nats | nats-clients |
| networkpolicies.networking.k8s.io | nats | nats-leafnodes |
| networkpolicies.networking.k8s.io | nats | nats-monitoring |
| networkpolicies.networking.k8s.io | nats | nats-routes |
| networkpolicies.networking.k8s.io | nats | nats-websocket |
| networkpolicies.networking.k8s.io | nats | nui |
| networkpolicies.networking.k8s.io | nats | nui-auth |
| networkpolicies.networking.k8s.io | nats | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | ntfy | default-deny |
| networkpolicies.networking.k8s.io | ntfy | dns |
| networkpolicies.networking.k8s.io | ntfy | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | ntfy | server |
| networkpolicies.networking.k8s.io | onemind-core | onemind-core-ingress |
| networkpolicies.networking.k8s.io | onemind-core | openfga-clients |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-authentik |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-backstage |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-cloudtak |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-n8n |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-stac |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-takml |
| networkpolicies.networking.k8s.io | onemind-data | postgres-ingress-thingsboard |
| networkpolicies.networking.k8s.io | onetak | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | opencost | gate-outpost |
| networkpolicies.networking.k8s.io | openremote | backup-egress |
| networkpolicies.networking.k8s.io | openremote | default-deny |
| networkpolicies.networking.k8s.io | openremote | idp-config-network |
| networkpolicies.networking.k8s.io | openremote | keycloak-network |
| networkpolicies.networking.k8s.io | openremote | manager-network |
| networkpolicies.networking.k8s.io | openremote | postgresql-network |
| networkpolicies.networking.k8s.io | openremote | proxy-network |
| networkpolicies.networking.k8s.io | ops | offsite-copy-egress |
| networkpolicies.networking.k8s.io | ops | platform-backup-egress |
| networkpolicies.networking.k8s.io | stac | allow-dns |
| networkpolicies.networking.k8s.io | stac | api |
| networkpolicies.networking.k8s.io | stac | api-writer |
| networkpolicies.networking.k8s.io | stac | browser |
| networkpolicies.networking.k8s.io | stac | default-deny |
| networkpolicies.networking.k8s.io | stac | gate-outpost |
| networkpolicies.networking.k8s.io | stac | migrate |
| networkpolicies.networking.k8s.io | stac | webodm-sync |
| networkpolicies.networking.k8s.io | stac-validation | default-deny |
| networkpolicies.networking.k8s.io | takml | default-deny |
| networkpolicies.networking.k8s.io | takml | dns |
| networkpolicies.networking.k8s.io | takml | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | takml | takml-server |
| networkpolicies.networking.k8s.io | takml | takml-vision-worker |
| networkpolicies.networking.k8s.io | takserver | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | takserver | tak-lb-proxy-ingress |
| networkpolicies.networking.k8s.io | takserver | tak-ldap-ingress |
| networkpolicies.networking.k8s.io | takserver | tak-nats-leaf-ingress |
| networkpolicies.networking.k8s.io | takserver | takserver-core-ingress |
| networkpolicies.networking.k8s.io | takserver | takserver-ignite-ingress |
| networkpolicies.networking.k8s.io | takserver | takserver-postgresql-ingress |
| networkpolicies.networking.k8s.io | thingsboard | bootstrap-network |
| networkpolicies.networking.k8s.io | thingsboard | default-deny |
| networkpolicies.networking.k8s.io | thingsboard | thingsboard-network |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-clickhouse |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-core |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-execute-gate |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-kubernetes |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-mediamtx |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-onemind |
| networkpolicies.networking.k8s.io | tool-gateway | agentgateway-egress-stac |
| networkpolicies.networking.k8s.io | tool-gateway | default-deny |
| networkpolicies.networking.k8s.io | tool-gateway | execute-gate |
| networkpolicies.networking.k8s.io | tool-gateway | mcp-clickhouse |
| networkpolicies.networking.k8s.io | tool-gateway | mcp-kubernetes |
| networkpolicies.networking.k8s.io | trivy-system | trivy-pilot |
| networkpolicies.networking.k8s.io | vaultwarden | default-deny |
| networkpolicies.networking.k8s.io | vaultwarden | dns |
| networkpolicies.networking.k8s.io | vaultwarden | platform-volume-backup-egress |
| networkpolicies.networking.k8s.io | vaultwarden | web |
| poddisruptionbudgets.policy | auth | authentik-server |
| poddisruptionbudgets.policy | backstage | backstage |
| poddisruptionbudgets.policy | clickhouse | chi-onemind-onemind |
| poddisruptionbudgets.policy | hermes | onemind-mcp |
| poddisruptionbudgets.policy | ingress-nginx | ingress-nginx-controller |
| poddisruptionbudgets.policy | kube-system | cilium-operator |
| poddisruptionbudgets.policy | kube-system | konnectivity-agent |
| poddisruptionbudgets.policy | kube-system | kube-dns |
| poddisruptionbudgets.policy | monitoring | grafana |
| poddisruptionbudgets.policy | monitoring | prometheus-operator |
| poddisruptionbudgets.policy | nats | nats |
| poddisruptionbudgets.policy | onemind-core | onemind-core |
| poddisruptionbudgets.policy | onemind-data | onemind-data |
| poddisruptionbudgets.policy | onemind-data | onemind-data-primary |
| poddisruptionbudgets.policy | takserver | takserver-api |
| poddisruptionbudgets.policy | takserver | takserver-config |
| poddisruptionbudgets.policy | takserver | takserver-messaging |
| poddisruptionbudgets.policy | takserver | takserver-nats |
| poddisruptionbudgets.policy | takserver | takserver-plugins |
| proxyclasses.tailscale.com |  | tailscale-default |
| storageclasses.storage.k8s.io |  | do-block-storage |
| storageclasses.storage.k8s.io |  | do-block-storage-retain |
| storageclasses.storage.k8s.io |  | do-block-storage-xfs |
| storageclasses.storage.k8s.io |  | do-block-storage-xfs-retain |
| volumesnapshotclasses.snapshot.storage.k8s.io |  | do-block-storage |
| volumesnapshotclasses.snapshot.storage.k8s.io |  | onemind-backup-retain |

## DigitalOcean Kubernetes node pools (2)

| Pool | Size | Configured count as returned | Nodes returned | Autoscaling | Minimum | Maximum |
| --- | --- | --- | --- | --- | --- | --- |
| onemind-ecosystem-cpu | s-8vcpu-32gb-amd | 1 | 1 | True | 1 | 1 |
| onemind-hub-core-v2 | s-8vcpu-16gb |  | 0 |  |  |  |

## Rotated pod and Job identities (12)

| API resource | Observation | Namespace | Name |
| --- | --- | --- | --- |
| jobs.batch | present at capture, not at recheck | ops | health-keeper-29930850 |
| jobs.batch | present at capture, not at recheck | ops | health-keeper-29930855 |
| jobs.batch | present at capture, not at recheck | ops | health-keeper-29930860 |
| jobs.batch | present at recheck, not at capture | ops | health-keeper-29930890 |
| jobs.batch | present at recheck, not at capture | ops | health-keeper-29930895 |
| jobs.batch | present at recheck, not at capture | ops | health-keeper-29930900 |
| pods | present at capture, not at recheck | ops | health-keeper-29930850-gfs8r |
| pods | present at capture, not at recheck | ops | health-keeper-29930855-qxsxc |
| pods | present at capture, not at recheck | ops | health-keeper-29930860-cpfmm |
| pods | present at recheck, not at capture | ops | health-keeper-29930890-cbzj7 |
| pods | present at recheck, not at capture | ops | health-keeper-29930895-jkjfk |
| pods | present at recheck, not at capture | ops | health-keeper-29930900-vd2bm |

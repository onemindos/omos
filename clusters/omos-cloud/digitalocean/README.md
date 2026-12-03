# DigitalOcean and Cloudflare layer of `omos-cloud` (not Kubernetes)

Written 2026-12-03 from the read-only export (`digitalocean/*.json`, kept outside Git) before the cluster is deleted. Nothing here is in Terraform today: `infra/main.tf` is marked "DO NOT APPLY" and does not describe this cluster. Use this file to rebuild the same shape elsewhere or to write a real Terraform/OpenTofu root.

Left out on purpose: access key ids, secret keys, API tokens, resource UUIDs, private network ranges (VPC, pod and service CIDRs), load balancer and droplet IPs, and the home IP in the CI runner firewall. The raw values stay in the local export, which is private.

## Cluster

| Setting | Value |
|---|---|
| Name | `omos-cloud` |
| Region | nyc3 |
| Kubernetes version | 1.36.6-do.0 |
| Control plane | HA on |
| Auto-upgrade | on |
| Surge upgrade | on |
| Maintenance window | Sunday 07:00 UTC, 4 hours |
| CNI | Cilium (DOKS default), Hubble on |
| CoreDNS autoscaler | on |
| Routing agent, GPU plugins, RDMA plugin | all off |
| Created | 2026-07-04 |
| VPC | custom `onemind-hub-vpc` in nyc3 (the default nyc1, nyc3 and sfo3 VPCs also exist and are not used by the cluster) |
| DO project | `OMOS-CLOUD` (Production, default project) |
| State at export | running, 0 worker nodes (standby) |

## Node pools

| Pool | Size | Labels | Scaling | Live nodes |
|---|---|---|---|---|
| `onemind-hub-core-v2` | s-8vcpu-16gb | `role=core` | fixed count, no autoscale | 0 |
| `onemind-ecosystem-cpu` | s-8vcpu-32gb-amd | `onemind.io/compute-role=ecosystem`, `onemind.io/site=cloud` | autoscale 1 to 1 (set by hand; `infra/ecosystem-workers/main.tf` says 1 to 4) | 0 |

Both pools were made by hand; only the ecosystem pool has a Terraform root. Manifests select nodes with those labels.

## Storage classes

All four use the DO CSI driver `dobs.csi.digitalocean.com`, expansion allowed, volume binding Immediate: `do-block-storage` (Delete), `do-block-storage-retain` (Retain), `do-block-storage-xfs` (Delete, xfs), `do-block-storage-xfs-retain` (Retain, xfs). Manifests are in `clusters/omos-cloud/hand-applied/_cluster/`. Rebuild trick: create classes with the same names on the new cluster and most PVC manifests need no change.

## Load balancer

One load balancer, created by the `ingress-nginx-controller` Service (type LoadBalancer, annotation `service.beta.kubernetes.io/do-loadbalancer-type: REGIONAL_NETWORK`, `externalTrafficPolicy: Local`). It recreates itself when that Service is applied, so nothing needs saving.

- Type: regional network, IPv4, round robin, no sticky sessions, no proxy protocol, no HTTP redirect.
- Forwarding: tcp 80 to 80 and tcp 443 to 443 (plain TCP pass-through; the nginx ingresses carry no TLS, Cloudflare terminates TLS).
- Health check: http `/healthz` on the Service health-check node port, every 3 s, timeout 5 s, healthy after 5, unhealthy after 3.

## Firewalls

| Firewall | Managed by | Rules |
|---|---|---|
| `k8s-<cluster-id>-worker` | DOKS | in: all tcp, udp, icmp from private ranges (10/8, 172.16/12, 192.168/16); out: all |
| `k8s-public-access-<cluster-id>` | DOKS (grown by the cloud controller for LoadBalancer node ports) | in from anywhere (IPv4 and IPv6): tcp 80, 443, 4222, 7422, 8080, 8089, 8443, 8446, 9100, 9443, 10256, 32520 (LB health check), 64738 |
| `onemindos-cloud-fw` | by hand | in from anywhere: tcp 22, 80, 443, 18790; udp 41641 (Tailscale WireGuard); icmp. Attached to no droplet |
| `onemind-ci-runner` | by hand | in: tcp 22 from one home IP (not recorded here); out: all. Tag `onemind-ci-runner`, no droplets |
| `onemind-content-private` | by hand | in: none; out: all. Tag `onemind-content`, no droplets |

Best guess of what the public ports are (inferred, not verified): 80/443 ingress, 4222/7422 NATS client and leaf, 8089/8443/8446 TAK server, 64738 voice, 9100 node metrics. Which of these should stay open on a rebuild is a decision for the founder.

## Volumes and snapshots (summary only)

- 84 block volumes in nyc3, 573 GiB provisioned (about 75 GB real data), none attached to a droplet. All created by the DO CSI driver (one per PVC).
- Size spread: 33 x 1 GiB, 10 x 2, 18 x 5, 11 x 10, 11 x 20, 1 x 100.
- 59 PVs are Retain in the audit count; 36 were patched to Retain for standby (annotation `onemind.io/standby-reclaim: Delete` records the original); 2 are Released.
- 107 volume snapshots: 83 made by Velero (expire 2026-12-16), 24 manual VolSync clones from Nov 7 to 8 (no expiry).
- Volume names are `pvc-<uuid>`; the PVC-to-volume mapping is in the live PVs, which are not in Git. Data is only recoverable from the Velero, VolSync (restic), CNPG barman and cluster-recovery copies.

## Spaces (S3-compatible object storage)

`doctl` cannot list buckets, so the names come from the access key grants (the list is complete only if every bucket has a grant: UNVERIFIED).

| Bucket | Region | Purpose (inferred) |
|---|---|---|
| `onemind-backups` | nyc3 | Primary backup target: Velero, CNPG barman, VolSync restic repos, the encrypted nightly `cluster-recovery` archive |
| `onemind-backups-sfo3` | sfo3 | Offsite mirror of `onemind-backups` (written by the `offsite-copy` job); versioning on; lifecycle rules `expire-overwritten-90d` and `abort-incomplete-uploads-7d` (set by hand) |
| `onemind-imagery` | not recorded | STAC app imagery store (readwrite grant to the STAC key) |
| `onemind-cloudtak` | not recorded | CloudTAK app storage (readwrite grant to the CloudTAK key) |

Access keys (names only, no ids or secrets): `onemind-offsite-copy` (read on `onemind-backups`, readwrite on the sfo3 mirror), `onemind-stac-app-20261024` (imagery), `onemind-cloudtak-app-20261024` (cloudtak), `onemind-recovery-20261009` (readwrite on `onemind-backups`), `onemind-full-access` (full access to everything, created 2026-03-14: **revoke at the end**). The secret halves are shown by DO only once and are not recorded in the repo.

## Cloudflare DNS (outside DigitalOcean)

Source: the four nginx Ingresses in the cluster plus the audit. The Cloudflare API was not called, so record types and TLS mode are UNVERIFIED. The records are proxied (orange cloud) and point at the load balancer; Cloudflare terminates TLS.

| Name | Ingress | Backend |
|---|---|---|
| `onemindos.dev` | `onetak/onetak-ingress` | `tak-portal` |
| `auth.onemindos.dev` | `auth/authentik-ingress` | Authentik server |
| `ws.onemindos.dev` | `nats/nats-ws-ingress` | NATS websocket |
| `tileserver.onemindos.dev` | `onetak/geo-services-ingress` | `tileserver-gl` |

The Tailscale tailnet ACL is in Git (`platform/core/policy.hujson`), but the device list, OAuth client and keys live in the Tailscale admin console.

## Not in this repo at all (keep elsewhere)

DigitalOcean API token, Cloudflare API token and tunnel credentials, Tailscale OAuth client, GitHub deploy key, the Spaces secret keys, the restic password and backup encryption key, the SealedSecrets private keys, and all Kubernetes Secrets. The founder is saving these separately.

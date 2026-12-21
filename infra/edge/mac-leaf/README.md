# mac-leaf — OneMind Mac Leaf Node

> **Status: retired on 2026-12-21.** The DOKS cluster this leaf forwarded to is offline
> (no working link since 2026-11-16). Nothing runs on the Mac any more. This folder is kept
> as a reference for a future Mac leaf that forwards to the home hub.

Zeus's MacBook Pro ran a NATS server named `zeus-mac` that forwarded NATS traffic between the
Mac (cockpit and hardware edge) and the NATS cluster in DOKS, over Tailscale, as a **leaf node**.
It was a forwarding pipe, not a peer bus: it kept no data of its own.

## Architecture (as last deployed)

```
Mac (zeus-mac)
└── nats-server 2.14.2 (Homebrew), launch job com.nats.server
    ├── accounts: $SYS (system) and OMOS; no_auth_user → local clients land in OMOS
    ├── JetStream: off (since 2026-07-29); all streams live on the hub
    └── leaf remote → omos-nats.tail717ba0.ts.net:7422 (DOKS, TLS), bound to account OMOS
```

- **Binary:** Homebrew `nats-server` 2.14.2 (`/opt/homebrew/bin/nats-server`), CLI `nats`.
- **Config:** `~/nats-data/nats-server.conf` (sanitized copy: [`nats-server.conf`](nats-server.conf)).
- **Launch job:** `~/Library/LaunchAgents/com.nats.server.plist`, label `com.nats.server`,
  `RunAtLoad` and `KeepAlive` (copy: [`launchd/com.nats.server.plist`](launchd/com.nats.server.plist)).
- **Working folder:** `~/nats-data` (logs only).
- **Accounts:** `system_account` is `$SYS`. Local clients use account `OMOS`; because
  `no_auth_user` is set, a client that sends no credentials is logged in as that `OMOS` user.
  The leaf remote is bound to `OMOS`, so everything local clients publish in `OMOS` is
  forwarded upstream.

### Ports

All five listened on every interface, the home network included (see the lessons below).

| Port | Use |
| --- | --- |
| 4222 | NATS clients |
| 8222 | HTTP monitoring (`/varz`, `/leafz`, …) |
| 8080 | WebSocket (no TLS) |
| 1883 | MQTT |
| 7422 | Leaf node listener (for leaves below this one; none were connected) |

### History

- **2026-07-01** first set up as a full server with JetStream plus a NEX node running the
  local bridges (`om-streaming-bridge`, `om-callout`, `om-http-gateway`, `om-bridge-mavlink`,
  `om-bridge-constellation`, `om-nex-ui`, `om_presence_v2.py`). That design is gone: none of
  those ran on the Mac at retirement and `nex` was not installed.
- **2026-07-29** changed to a forwarding-only leaf: JetStream off.
- **July to mid-November** the leaf link worked.
- **2026-11-16 onward** no link; the server kept retrying an upstream that was offline.
- **2026-12-21** retired: the launch job was stopped and removed.

## Rebuilding a Mac leaf

Point the new leaf at the live hub (the home server), not at `omos-nats`. Apply the
lessons below before it goes on the network.

1. Install: `brew install nats-server nats-io/nats-tools/nats`
2. Create `~/nats-data` with mode 700.
3. Copy [`nats-server.conf`](nats-server.conf) to `~/nats-data/nats-server.conf`, change the
   leaf `urls` to the hub, and replace `LEAF_USER`, `LEAF_PASSWORD`, `SYS_USER`,
   `SYS_PASSWORD`, `ACCOUNT_USER` and `ACCOUNT_PASSWORD` (credentials: see below). The two
   account users must differ; `no_auth_user` names the `OMOS` one.
4. Install and start the launch job:
   ```bash
   cp launchd/com.nats.server.plist ~/Library/LaunchAgents/
   launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.nats.server.plist
   ```
5. Check it (use the client port you chose; see the port clash below):
   ```bash
   nats server info --server nats://127.0.0.1:4222
   grep "Leafnode connection created" ~/nats-data/nats-server.log
   ```

To stop it: `launchctl bootout gui/$(id -u)/com.nats.server`.

## Lessons for a rebuild

**Port clash with the Docker dev NATS.** The OneMind OS dev stack in Docker also listens on
`127.0.0.1:4222`. NATS CLI contexts that point at `localhost:4222` or `127.0.0.1:4222` reach
whichever server answers that address, which was mostly the Docker one. Give the leaf a
different client port, or bind it to one address that nothing else uses, and name the CLI
context after the server it reaches.

**Config errors hit while building it** (from `nats-stderr.log`):

- `no_tls` is only valid inside `websocket {}`.
- Leaf nodes and gateways need a `system_account`.
- MQTT needs `server_name`.
- A JetStream cluster needs `cluster.name`.
- Cluster and gateway names must not clash.
- `default_account` is not a valid field.

**Security fixes to make** (the last deployed config had all of these problems):

- **No plain-text password in the config.** The leaf password sat in the remote URL. Keep the
  upstream credential out of the config file: use a credentials file (nkey or JWT, mode 600)
  via the remote's `credentials` option, or the system keychain if a supervising app starts
  the server.
- **Real account passwords.** The two local account passwords were short dictionary words.
  Generate long random ones, or use nkeys.
- **Bind client ports to one address.** Every port listened on the home network. Set `host`
  (and the `websocket`, `mqtt` and `http` hosts) to `127.0.0.1` or the Tailscale address, and
  drop listeners nothing uses (the leaf listener on 7422 had no leaves).
- **TLS for WebSocket and MQTT,** or turn them off. Both ran without TLS.
- **Upstream TLS verification on.** The remote used `tls { insecure: true }`. Verify the hub's
  certificate against its CA (`tls { ca_file: … }`).

**Log rotation leaves old files behind.** `logfile_size_limit` rotates the log, but rotated
files are never deleted, so they pile up in `~/nats-data`. Add `logfile_max_num` or clean
them up on a schedule.

## Files

| File | Purpose |
|---|---|
| `nats-server.conf` | Last deployed config, sanitized (credentials replaced with placeholders) |
| `launchd/com.nats.server.plist` | Launch job that ran the server (label `com.nats.server`) |
| `launchd/com.onemind.natsdata-guard.plist` | `.DS_Store` cleaner for `~/nats-data`; was not loaded at retirement |
| `onemind.conf.template` | Older account-topology template (CORE / FABRIC / INTERFACE); not what was deployed |
| `ffmpeg-cam-push.plist` | Mac camera push to the TAK media server; separate from the leaf |

## Credentials Location

**1Password → 00-24 SO (Sovereign Operations) → "omos-mac-leaf-node"**
Contains: LEAF_USER, LEAF_PASSWORD and the full config with real credentials. Not rechecked
at retirement; confirm the item before relying on it.

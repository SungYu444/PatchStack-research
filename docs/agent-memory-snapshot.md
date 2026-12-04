# Agent persistent-memory snapshot — 2026-12-04 (pre-reset backup)

Verbatim snapshot of the agent's persistent cross-session memory store, taken
before a session reset. Sanitized: no credentials, no vulnerability details,
no target findings (target names + phase status only, per repo policy).

## Entry 1 — Execution environment

Docker on this host = Podman 5.4.2 rootless behind /usr/bin/docker; daemon =
systemd user podman.socket. Keep fixed:

1. docker context `podman-user` is default (works without DOCKER_HOST;
   docker.sock permission-denied in errors.log = missing DOCKER_HOST).
2. Podman compat maps clients' PidsLimit=0 to pids.max=1 → "can't fork"
   errors; fix = terminal.docker_extra_args=['--pids-limit=2048'] (persisted).
3. proxy.enabled must stay false — iron-proxy unconfigured, blocks sandbox
   creation.
4. terminal.backend=docker, image nousresearch/hermes-sandbox:desktop (no
   /.dockerenv marker, no bc; hostname = container id).

Sandbox breaks: check errors.log, `systemctl --user start podman.socket`.
Sandbox mounts /root/.hermes READ-ONLY, no hermes CLI/podman socket inside —
host-side config/plugin installs need the user. Honcho self-host plan:
honcho start --setup basic; hermes plugins install honcho; hermes memory
setup honcho (baseUrl 127.0.0.1:8000).

Kanban (Approach B): kanban_* tools absent from sandbox sessions; enable
host-side `hermes tools enable kanban` + /reset; kanban.db + dispatcher live
on host, invisible from sandbox.

## Entry 2 — WP/Patchstack research program

WP/Patchstack research (sunni, lab /root/research, skill
'wordpress-vuln-research'): never print wp-config values, DB passwords,
cookies, nonces, salts, tokens — report name/presence/sanitized only; max 2
concurrent flash subagents; analyzers sequential; record peak RAM on first
static+dynamic; <1.5 GiB free = stop+report; loop NEVER ends (user): 2h
#learning cadence + checkpoints happen INSIDE the loop, never stop after a
report/cycle — always queue and start next work. SKILL.md v1.1.0 amendments
approved+applied (ledger 6 patches). Phase 3 unblocked via NEXT-TARGET-001→A
+ APPROVE-TARGET-001→A: target backwpup 5.7.9 approved, Phase 4 in progress
(#general thread 'Phase 4 — backwpup'; interim notes
reports/phase4-backwpup-mapping-interim.md; snapshots backwpup +
backwpup-active; PHP 8.4 smoke PASS; all backwpup_* caps admin-only → most
stock surface out of scope by role). Discord rules: #decision ONLY for
decision cards; progress talk in #general threads (new thread per topic).
Final vuln confirmation requires stock-WP repro without lab-determinism.php
unless proven irrelevant; WP_HTTP_BLOCK_EXTERNAL is app-layer only, never
claim OS egress firewall.

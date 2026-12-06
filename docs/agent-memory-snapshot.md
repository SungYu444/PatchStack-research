# Agent persistent-memory snapshot (sanitized, 2026-12-06)

Verbatim snapshot of the research agent's persistent memory at this date, with
credentials, channel IDs reduced to role labels, and host paths kept generic
where they name no person or service. This is a durability/continuity artifact:
it documents how a long-running autonomous research program carries context
across sessions.

<snapshot>
Docker on this host = Podman rootless behind a docker shim; daemon = systemd
user podman.socket. Fixed facts: (1) podman-user context is the default;
(2) sandbox clients need an explicit PidsLimit bump (pids.max=1 otherwise
breaks forking); (3) outbound proxy disabled; (4) sandbox image is a
desktop-flavored research image with the skills tree mounted READ-ONLY and no
hermes CLI or container socket inside the sandbox.

Research program conventions: never print secrets (config files, DB passwords,
cookies, nonces, salts, tokens, keys) — names only; at most 2 concurrent
low-cost workers; analyzers run sequentially; stop and report below a free-memory
floor; the autonomous loop NEVER terminates by design (2-hourly educational
reports and checkpoints happen INSIDE the loop); skill-file amendments require
an audit-log entry. Bounty-eligibility lessons: accepted finding types with
their conditions only; role-based access quirks granted through the plugin's
own UI are a rejection category; enumerate what a plugin STORES inside the
web root; advisory-history targets are freshly hardened, so prefer a
never-audited candidate pool; verify worker claims live instead of trusting
self-reports. Final vulnerability reproduction must work on a stock
WordPress install without lab determinism helpers.
</snapshot>

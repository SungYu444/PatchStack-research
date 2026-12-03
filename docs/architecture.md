# Lab architecture (sanitized)

An isolated, loopback-only WordPress research lab runs inside a disposable sandbox container.
No host firewall, container networking, VPN, or external infrastructure is modified.

## Principles
- Everything binds `127.0.0.1`; a listener check fails on any non-loopback socket.
- MariaDB and PHP (built-in server + router) run as plain processes, controlled by one script.
- WordPress installs are per-target; a snapshot is taken **before any HTTP traffic**, and a
  verified restore proves byte-identical database and file state.
- Test identities cover the standard WordPress roles; credentials are randomly generated at
  runtime, stored in a 600-permission file, and never printed or logged.

## Layout (generic)
```
/research/
├── tools/     verified tooling (WP-CLI phar, analyzers, supply-chain transcripts)
├── lab/       controller, config, database dir, installs, snapshots, fixtures, logs
├── targets/   original artifacts (frozen) + working copies
├── findings/  local-only finding evidence
└── logs/      network contact log, outbound-attempt log, progress reports
```

## Determinism model
The clean state is the pre-traffic snapshot. A must-use plugin disables WordPress core's
automatic update checks and scheduler writes so restores stay byte-identical; a second
"stock-mode" install without that plugin is used for final reproduction of any finding.
WordPress's own benign bookkeeping (cron rescheduling on `init`, transient computation) is
documented and excluded from restore verification.

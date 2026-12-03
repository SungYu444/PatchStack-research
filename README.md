# PatchStack-research

Durable, sanitized documentation for a phase-gated WordPress plugin security-research
program conducted in an isolated local lab. Raw evidence, findings, and target-specific
material stay **local** and are never published here.

- Target data, attack-surface maps, hypotheses, PoCs, and vulnerability information are **not** in this repository.
- Everything here is methodology, architecture, and tooling documentation.

## Layout
- `docs/` — methodology, lab architecture, security boundaries, supply-chain verification
- `lab/` — non-secret lab controller scripts and templates (loopback-only research lab)
- `learning/` — generic, sanitized lessons-learned (no target specifics)
- `targets/` — sanitized progress index only (target name + phase; no findings)

## Branch model
- `main` — human-reviewed only
- `research` — automated sanitized documentation writes; reviewed and merged manually

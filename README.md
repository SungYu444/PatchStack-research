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
- `research` — automated sanitized documentation writes (SAFE-class only:
  methodology, architecture, tooling, public target-status metadata)
- `main` — `research` is merged into `main` automatically for SAFE-class
  updates ("nothing serious": no target-specific material, no vulnerability
  information); anything target-specific or REVIEW-class stays on `research`
  and waits for human review

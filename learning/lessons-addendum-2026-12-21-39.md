# Lessons addendum — 2026-12-21 (39, class-level; no target names)

- L-072: A census tool's DEFAULT EXCLUSION LIST can erase a plugin's entire AJAX surface: one
  small scanner plugin kept every handler in `lib/`, a directory the census excludes by
  default alongside vendor/node_modules, and the census answered "no registrations found" on
  a plugin with eight handlers. The literal-grep cross-check caught it (the grep counts
  registrations; the census counts only what its include rules admit). Order is now:
  literal grep first, then the census with `--exclude` narrowed (or the guard-order
  instrument, which scans every directory), and treat a near-empty census on a non-trivial
  plugin as an instrument misconfiguration until the grep agrees with it.

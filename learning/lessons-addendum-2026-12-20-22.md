# Lessons addendum 22 — 2026-12-20 (class-level, no target names)

- L-043: A verdict cell that exceeds the ledger classifier's per-cell length
  cap is silently skipped and the row lands UNCLASSIFIED even when it starts
  with the status word — the cap check and the status-word check are
  independent traps on the same column. After adding rows, diff the per-row
  (id, state) list, not the totals; keep verdict cells short enough that the
  status word sits well inside the cap.
- L-044: A plugin whose free build documents its own refusal-budget design
  in code comments (key-space bounding, gate/handler precedence) has already
  had the standard advisory classes applied by its authors; weight that
  surface accordingly in triage, but still read the write path — the
  sanitization control, not the commentary, closes the XSS class.
- L-045: Some WP-CLI subcommands reject --skip-update-check while others on
  the same binary accept it; build the wp alias without global flags and add
  --skip-update-check only to the list/get commands that need it.

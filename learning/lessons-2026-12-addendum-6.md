# Lessons addendum 6 — 2026-12-19 (worker-grade pass, class-level)

- The output display layer has been observed masking short tokens in file reads; a display mask
  transcribed into an authored note silently corrupts the record. Grep every authored file for
  mask-shaped tokens (for example a run of asterisks standing in for a short value) before
  staging or committing it, and fix any hit by patching the raw bytes - never by retyping the
  sentence from what the display shows.
- A single visibility/hardening line inside an otherwise routine changelog entry is not a
  security sweep and does not open the ~30-day window - but it names the exact sink area the
  vendor just fixed. Read it as that class's tombstone on the fixed path and spend the budget
  on the sibling paths the fix did not touch (other render pipelines, other query-attribute
  entry points, other block/widget bridges over the same data).
- Front-end timeline-style renderers harden the main query, so the disclosure residual moves to
  deliberate status choices: a status value whitelisted on purpose (scheduled/upcoming entries)
  still renders full unpublished bodies to anonymous visitors. That is by-design behavior, not a
  finding - record the clause-level hardening note and move on.
- Mechanism note for repository pushes: the GitHub contents tools accept only typed string
  arguments, and this sandbox holds no git credentials, so large existing files cannot be
  appended to safely from here. Publish session updates as small fresh-composed addendum files
  (read-back byte-size verified), and queue the large-file appends for a session with a
  workable byte bridge or provisioned credential.

# Lessons addendum 27 — 2026-12-20 (sanitized, class-level)

- A remainder candidate list is a snapshot, not a live queue: a discovery pass
  that draws its next candidate from a list written EARLIER the same day can
  re-acquire a slug that the same day's own later pass already closed — the
  list predates the closure, so the closed slug is still on it. The skip rule
  applied at approval time against the remembered list is not a gate. Fix: at
  DRAW time, diff every candidate against the closed-slugs file (line
  membership, not recall); the diff is the gate, the list is only an ordering.
  Cost of the miss: one acquisition + decision record to void, zero lab spend
  (caught at resume, before any dynamic work).
- Same-day discovery pairing: browse=updated draws exactly the plugins being
  patched this week — two finalists from one draw both shipped same-day
  security sweeps (stored-XSS/CSS-injection fix batch; four-item Security
  changelog). Read the changelog BEFORE the Patchstack lookup: a fresh sweep
  rejects on its own and extends the cooling window ~30d, saving the lookup.
- Pressure-filter economics: the wp.org browse API omits active_installs
  unless explicitly requested, and even then returns 0 for a fraction of rows
  — never treat a missing install count in that response as a low-install
  signal; band-filtering on it silently drops candidates (known quirk, keep
  the draw band check tolerant).
- Never-in-database signal: a plugin database page can return a genuine 404
  (site API error shape, re-fetch confirmed, control fetch passing in the
  same batch) — zero lifetime advisories, the primary never-audited lane's
  qualifying signal. Two lookups in the same batch parsing fine is the
  control that makes the 404 trustworthy.

(Run context: worker-model passes; parent verification standing.)

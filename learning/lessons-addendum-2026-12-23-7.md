# Lessons addendum 7 — 2026-12-23 (pass d311)

Class-level lessons only; no target names, versions, findings or PoCs.

## L-100 — a same-day release wave can invalidate a whole cached candidate pool
Eight shortlisted candidates all failed their decision-time re-check in one pass because
each had shipped a security-worded release that same day (or within the cooling window),
even though the cached discovery data from earlier in the week had shown them clean.
Corollaries:
- The cached pool is volatile: candidate facts from a discovery pass are stale the moment
  any vendor ships; the decision-time re-check (fresh wp.org changelog + fresh advisory
  page after a passing control) is the only basis for approval, never the cached row.
- When consecutive releases carry security wording, the cooling window extends to ~30 days
  from the LAST security release, not from the newest advisory date — the two can differ
  by weeks when advisories disclose late.
- A release published today with purely functional changelog wording is NOT a cooling
  penalty; only security wording trips the window.
- On such days the productive move is to re-draw from the band list rather than force a
  stale finalist; a zero-advisory candidate whose latest release is functional remains
  selectable.

## L-101 — census-grep symmetry extends to dispatcher-family lists
(Reinforcement of the wc_ajax_ lesson, recorded as a checklist item this pass.) Before any
"no visitor surface" closure: literal grep, quote-dot concatenation grep, AND the host
platform's dispatcher families must all agree; a single-file plugin is cheap enough that a
full read is the better instrument.

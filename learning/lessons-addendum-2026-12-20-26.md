# Lessons addendum 26 — 2026-12-20 (class-level, no target names)

- L-051: The official plugin-information API can omit the active-install
  count from a response even when NO fields subkey was requested (a known
  quirk zeroes unstated fields only when a fields map is set — this case
  shows the field can also be absent by itself). Install bands gate target
  eligibility, so confirm the band with an explicit
  request[fields][active_installs]=1 query at the decision-time re-check;
  an absent field reads as unknown, never as "below the floor".
- L-052: A second status-shaped first word confirmed in the ledger
  classifier hijack class: an impact cell beginning with the noun form of
  "status" (e.g. a status-flag description) is eaten as the row's status
  cell and lands the row unclassified while looking decided. The general
  rule stands: keep the status verdict as the FIRST characters of the
  Status cell and start every other cell with a non-status word; after
  every ledger edit diff the per-row (id, state) list, not just totals.

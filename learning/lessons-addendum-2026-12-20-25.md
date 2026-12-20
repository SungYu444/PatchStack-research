# Lessons addendum 25 — 2026-12-20 (class-level, no target names)

- L-049: A recency-biased listing draw (browse=updated) returns ONLY plugins
  updated within the last day, so a dormancy floor (45 days without a
  release) filters that draw to zero rows by construction — the floor is not
  violated by every candidate, it is undefinable on the draw. Apply lane
  floors only to draws that carry release age (search results, newest-page
  paging) or compute release age from the decision-time re-check; a filter
  applied to a structurally-incompatible draw silently degenerates into the
  weaker filter (here: the 2-week cooling rule alone).
- L-050: The vulnerability-database page and the official plugin API can
  disagree by one release (database shows the previous head). Take the
  official API as authoritative for version identity at the decision-time
  re-check; the database page remains the source for installs, VDP flag and
  advisory history only. Note the mismatch in the decision file instead of
  silently trusting either side.

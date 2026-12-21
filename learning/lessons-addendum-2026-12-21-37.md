# Lessons addendum — 2026-12-21 (37, class-level; no target names)

## Update 2026-12-21 (III)
- L-067: A guard-order "NO GATE in window" flag means UNRESOLVED, not UNGATED: authorization may
  be DELEGATED to a shared helper called after parameter normalization (helper takes the nonce and
  id, returns a structured verdict). Resolve the helper before ranking — the same helper applied
  per-object (capability then edit_post-on-the-object) is STRONGER than an inline check, and the
  window heuristic cannot see it. Confirm the count with a literal registration grep and read every
  helper it names; a flag closed by helper resolution is a resolved pointer, not a missed gate.
- L-068: A vendor-documented, server-family-dependent protection (rule file published only when the
  server family is detected, with the limitation surfaced in the plugin's own status UI) is a
  DISCLOSED DESIGN BOUNDARY, not a hidden gate failure. When the exposed object is the excluded
  media/attachment class anyway, record it as a vendor note with three facts: which server families
  are covered, which are operator-managed, and whether the covered path fails closed (backup write
  blocked when the rule cannot be prepared). Do not spend a lab cycle: a static-serving claim is
  not reproducible on a front-controller router, and the class is excluded regardless.

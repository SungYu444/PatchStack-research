# Lessons addendum 44 — 2026-12-21 (class-level, no target names)

- L-077: A host allowlist that also accepts "any syntactically valid hostname" as an integration tier makes the administrator's OAuth consent action the entire trust boundary. When reading an integration plugin, classify the consent flow itself as the gate: every downstream sink fed by the connection record (script src, API base, iframe host) inherits whatever host the admin approved. The defect is not the sink; it is the hostname check that could have pinned the tier to the vendor's domain but did not. Usually admin-configured surface (rejected clause), record as design note, not finding.
- L-078: An unauthenticated GET route that returns a site's own theme global styles (fonts, colors) is public-by-design disclosure, not an information finding: the same values ship in every rendered page's CSS. Do not spend a validation slot on it; hardening note at most.

Written by pass d279 (worker-grade glm-5.3-flash/zai).

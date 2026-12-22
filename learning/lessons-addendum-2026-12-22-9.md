# Lessons addendum 9 — 2026-12-22 (d290, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## Update 2026-12-22 (IX)
- L-056: The wp.org `browse=updated` listing is an ordered stream of ~84k rows whose head pages
  are all same-day releases (page 30 is still ~4 days old; page 80 = 10d, page 160 = 25d,
  page 320 = 120d). A release-age band must therefore be DRAWN by page range, not filtered from
  the head pages: 14-45d sits around pages 105-185, the 45-120d never-audited window around
  pages 190-320. Requesting `last_updated` in the fields and binary-probing three pages maps the
  page-to-age curve in minutes; filtering the head by any age floor is empty by construction.
- L-057: The same-day sweep filter (L-053) must be applied to the LIVE wp.org head at decision
  time, not to the version recorded at draw time: a finalist drawn yesterday can have a security
  release shipped overnight that the held archive does not contain. Compare the draw-time version
  against `version` + `last_updated` in the plugin_information reply and re-read the changelog
  head; a mismatch means the archive is stale and the candidate is rejected on the new head.

## Triage pattern (class-level)
- An importer/demo plugin whose only AJAX surface is nonce-gated with all mint sites on
  `manage_options` menu pages closes at triage even when two handlers lack in-handler capability
  checks: the mint site decides (L-054). Census caveat: loader-class registration indirection
  (`$this->loader->add_action(...)`) makes the automated census report zero registrations —
  resolve the loader by hand and grep for `wp_ajax_` inside the class that owns the registrations.

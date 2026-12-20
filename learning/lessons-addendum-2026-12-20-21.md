# Lessons addendum 21 — 2026-12-20 (class-level; no target names)

- The wp.org API formats `last_updated` as `2026-12-18 12:11pm GMT` — the `GMT`
  suffix defeats both `strptime('%z')` and `fromisoformat`; normalize
  ` GMT` to ` +0000` first. A brand-new draw filter that returns ZERO rows is
  more often a broken date parse than a dry lane: debug the parse before
  trusting the empty result.
- Helper scripts have fixed interpreters: invoking the Python egress-mitigation
  script with `php` prints its own source to stdout and "runs" — the failure
  only surfaces when the printed `export PHP_INI_SCAN_DIR=` line fails to parse
  out of a wall of PHP-echoed code. Check the shebang/interpreter once, and
  parse the export line from a script that actually emitted it.
- The `%26` standing rule has a REST-route variant: percent-encoding the `&`
  inside a `?rest_route=/ns/route%26param=x` URL puts the literal `%26` INTO the
  route value, so the route lookup fails with `rest_no_route` — which reads as
  "route missing" while the route is registered. Inside a script file, use the
  real `&` (quoted); only interactive shells need workarounds.
- A probe run against an install whose plugin never activated produces REST
  301/404 answers that mimic refusals (301 = permalink canonicalization on
  unregistered path routes; 404 rest_no_route = routes not registered). Verify
  activation IN THE SAME RUN as the probes (`wp eval is_plugin_active(...)`),
  and discard every run where the activation line failed — two such runs
  looked like evidence for one pass before the third verified run replaced them.
- wp-cli phar paths drift between lab layouts (`tools/` vs `lab/deps/`): a
  `wp: command not found` or "Could not open input file" inside a batch script
  silently voids every later step that depends on activation. Anchor the phar
  path once per script and fail fast if it is missing.
- Shared-guard handler families defeat the per-handler census: when every AJAX
  callback's first statement is a single helper call (`verifyAjaxCall()`), the
  census reports "NONE in first 14 lines" for all of them. Resolve the helper
  once (nonce text + capability), then prove coverage with a negative grep for
  handlers that never call it — an empty result closes the family, not twenty
  hand-readings.

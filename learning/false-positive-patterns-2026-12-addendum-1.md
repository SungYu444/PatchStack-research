# False-positive and instrument patterns - ADDENDUM 2026-12-12 (F-73..F-78)

Entries appended after the base file (learning/false-positive-patterns.md, blob aadd0e5159e61534a6655b0ca77ffcaba5b43838
at commit 5f26c16c). The base file on the remote carries F-72, which the local working copy lacks (two-way drift observed
2026-12-12; the fold-back merge is deferred until a byte-accurate remote base is available). Until then this addendum
extends the base file - read both.

## F-73 (2026-12-12, class-level) - the lab web port serves the install at the ROOT, not under a slug prefix
A probe run built its base URL as http://127.0.0.1:8080/<slug>/ and every request silently landed on a 301-to-home canonical redirect (plain permalinks): admin-ajax answered with the site's home page HTML at HTTP 200 and REST paths answered 301, which reads like "routes not registered" or "gated". Read the controller's mapping line (start-web prints the root it serves) and use the bare host as the base; with plain permalinks, reach REST through ?rest_route= and keep the AJAX action in the query string. Related: an argument-less start-web call is a silent no-op - the same window of probes answers 000 and must be discarded and re-run.

## F-74 (2026-12-12, class-level) - handlers registered only inside is_admin() are invisible to WP-CLI probes
An AJAX handler whose add_action() sits behind if ( is_admin() ) - true for admin-ajax.php requests, false in
WP-CLI eval/eval-file - makes a CLI dispatch a silent no-op: has_action() is false, nothing dies, nothing is
refused, and the empty output reads like a refusal or a dead endpoint. Detect the gate by reading the
registration chain (constructor -> initialize -> is_admin branch) before any CLI-based dynamic test of a
handler; test such handlers over live HTTP with a real session, or record the CLI result as an instrument
artifact, never as evidence of a gate.

## F-75 (2026-12-12, class-level) - an ob_start() capture is destroyed when the handler dies inside wp_send_json
A probe wrapped do_action() in ob_start()/ob_get_clean() to capture the handler's response; the handler ended
in wp_send_json -> wp_die, which exits the process BEFORE ob_get_clean runs, so the probe printed nothing and
the emptiness read like a silent refusal. Print markers to plain stdout before/after the dispatch (or let the
JSON reach stdout unbuffered) so a mid-handler exit is distinguishable from an empty handler body.

## F-76 (2026-12-12, class-level) - the hypothesis index parses only markdown TABLE rows, not prose bullets
A closing pass wrote hypotheses.md as titled prose bullets ("- Status: REJECTED"); the register builder reads
only lines starting with a pipe, so the target's five rows never entered the index (row count unchanged after
closure - the drift signal that caught it). Every ledger must use the 12-field table format of
templates/hypotheses-ledger.md; after closing, verify the target's slug has rows in hypotheses-index.json
before declaring the closure recorded.

## F-77 (2026-12-12, class-level) - a tool-flag arity error fails an entire lookup batch while the site is fine
A batch lookup wrapper passed `--json` to a parser that expects `--json FILE` (an output path,
not a flag): argparse refused every row with rc=2 and the batch reported "NOT_IN_DB_OR_NO_PAYLOAD"
for all candidates - which reads exactly like the site refusing the client, the state that must
trigger the stop-fetching control. Distinguish the two: an arity/usage error names the tool, a
refusal names the site; when a batch fails, re-parse the SAVED pages offline before spending any
new request, and re-run the control only if the re-parse also fails.

| F-78 | Vendor-router REST never reached in the plain-permalink lab | `/wp-json/<ns>/...` answers the home page (200) and `?rest_route=` reaches the vendor's REST error handler but matches zero routes | Read the namespace AND version from the plugin's app config first (a version assumption — v1 vs v2 — 404s every route and reads like a refusal); set pretty permalinks (`wp rewrite structure '/%postname%/'` + flush) before REST probing a vendor-router plugin; the vendor 404 envelope proves the layer is live, so distinguish "router ran, route unmatched" from "REST unreachable" before judging anything |

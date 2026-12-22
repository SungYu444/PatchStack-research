# Lessons addendum 13 — 2026-12-22 (d295, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## L-067 — a census that excludes a directory reads a lib-registered plugin as "no surface"
A plugin registered every one of its hooks from inside its `lib/` directory; the AJAX census
script's exclusion list (`vendor, lib, node_modules, languages`) made it report ZERO wp_ajax_
registrations for a plugin that actually exposes 20 admin-ajax handlers. A zero count from a
filtered instrument is a claim about the filter, not the surface. Cross-check every automated
count with a literal grep over the WHOLE tree before writing "no surface" anywhere, and record
the exclusion list alongside the census result.

## L-068 — a delegated gate helper is a gate when the throw path is silent
A guard-order instrument flagged every handler "NO GATE" because its gate vocabulary recognizes
only inline nonce/capability/exit statements, while the plugin funnels all 21 handlers through
one helper that verifies nonce + capability and throws. The helper IS a gate when three things
hold, verified once in its body: it is the handler's first statement (before any superglobal
read), it throws on failure, and no caller catches the throw (an uncaught exception in an AJAX
handler is a fatal — no JSON, no fallthrough). The one catch site found only downgraded to a
fresh random value with no side effect. Read the helper once, then judge call sites by the
pattern; note the instrument's blind spot in the record instead of trusting its flag.

## L-069 — a disclosure-class lead dies twice when the software has no VDP program
A backup plugin's artifacts (site-wide archives and a dot-prefixed tmp folder holding dump
parts, under the web root, protected only by an empty index.html and filename entropy) is the
classic unauthenticated-fetch lead — and it is unprocessable in a bounty program on two
independent grounds: the class routes through the limited/VDP lane, and the software carries no
VDP program. Compute the name-entropy math in the triage note (~2^30 per component here), name
both closing clauses, and never spend a lab cycle: the static-fetch question is also
web-server-dependent, which the front-controller lab cannot answer anyway. The record's value
is the hardening note, not a test.

# Lessons addendum 45 — 2026-12-21 (worker-grade pass d280, glm-5.3-flash/zai)

## L-079 (class-level) — a WooCommerce wc_ajax surface is invisible to a wp_ajax census
ajax-guard-census.py (and a literal grep for `wp_ajax_`) both answer "no visitor surface" for a
plugin whose only handlers are registered on `wc_ajax_<event>` — WooCommerce's own AJAX endpoint —
especially when the registrations sit in a loop over an array of event names, so the literal
`add_action( 'wc_ajax_...` line appears exactly once and the grep undercounts too. A
WooCommerce-dependent plugin must additionally be grepped for `wc_ajax_` (including the
quote-dot concatenation shape) and for arrays of event-name strings before any "no reachable
actor" conclusion. Same family as the earlier concatenation lesson: registration lines built by
code are invisible to literal greps; resolve the prefix, count the array, read each handler's own
gate.

# Lessons addendum 2026-12-22 (XIV)

## L-070 — a rest_authentication_errors bypass filter is its own gate: audit it as one
SaaS connectors increasingly register a priority-999 filter on `rest_authentication_errors` whose
job is to lift a site-level REST block (security plugin or host config) for their own routes. Such
a filter is a second authentication layer and must be audited statement by statement: the route
match must be anchored (prefix at position 0), the filter must re-run the plugin's own credential
verification and return the original error when it fails, and it must early-return when the
incoming result is not an error (never widen a non-blocked site). The audited instance did all
three and additionally fails closed under pretty permalinks, where the route is read from
`query_vars['rest_route']` (empty on rewrite-based resolution) — the bypass silently stops working,
a functional defect on the vendor side, not a hole. Audit signature: `add_filter(
'rest_authentication_errors', ...)` combined with a route-prefix or path substring check.

## L-071 — machine-to-machine connectors close or open at the keymint
For an API-key-gated connector the handlers behind the gate are actor-excluded by construction
(the key-holder is the site's own delegated service); the entire finding question compresses to
four properties of the gate: the key is minted from a CSPRNG, the comparison is timing-safe
(hash_equals), the check fails CLOSED when the key option is unset, and the key is never disclosed
outside the administrator setup screen. Verify those four and the surface is done — one anonymous
probe per route plus one valid-key positive control (proving the route is live and the key is the
only gate) completes the closure with dynamic evidence. Telemetry check before activation stays
mandatory: connectors can phone home even when the publish path does not.

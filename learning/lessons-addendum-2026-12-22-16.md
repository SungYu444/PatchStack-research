# Lessons addendum — 2026-12-22 (pass d298, class-level)

## L-074 — a plugin folder whose .htaccess GRANTS access marks an intentionally public non-WP endpoint
An `Options -Indexes` + `Require all granted` (both Apache 2.4 and 2.2 forms) file inside a plugin
directory is not protection - it is the opposite: the vendor deliberately serves that PHP file
directly, outside WordPress, so every check it relies on must live in the file itself. Map such
endpoints as direct unauthenticated attack surface at triage, read their in-file gate before the
registered hooks, and remember the lab router question (an extensionless or direct path may be
served by the web server, not routed through WordPress) when reproducing.

## L-075 — a token keyed with a public constant is a fingerprint lock, and the fingerprint is per-runtime
A gate token computed as HMAC(public_key, php_uname + ini paths + loaded_extensions + clock tick)
is stable but carries no secret - its real entropy is the server's exact fingerprint. The live lab
surprise: a token computed OFFLINE from the same nonces.php was refused by the web runtime, because
the CLI PHP and the web-server PHP resolve different fingerprints (ini scan dir, extension list).
Consequences for validation: an offline-computed "predicted token" proof can false-negative; either
mint the token under the serving runtime or record the refusal honestly as a per-runtime
fingerprint difference, and grade the gate by fingerprint entropy, not by the public key alone.

## L-076 — print_r($_SERVER) minus a blacklist is a deny-list over an attacker-influenced array
Environment-dump diagnostics that subtract a fixed key blacklist (HTTP_COOKIE, PATH, SCRIPT_* ...)
leave every key the blacklist author did not enumerate: REDIRECT_* chains, host-set custom vars,
and the full forwarded-header set. The response also reflects the request's own Origin header into
Access-Control-Allow-Origin with credentials allowed. Treat any such endpoint as disclosure-class
hardening material: judge it by what a NON-blacklisted host var carries on real stacks, and never
by the blacklist's length.

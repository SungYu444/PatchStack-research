# Lessons — 2026-12, addendum 10 (generalized, class-level)

1. Census gate-columns hide two-gate wrappers: when a plugin funnels every AJAX handler
   through one `nonce_and_permission()` helper, gate-order tools show the nonce but not
   the capability. Open the helper once, then resolve every N-only cell through it —
   do not report nonce-only writes without that step.
2. Registration-time gating beats in-handler gating for whole features: controllers that
   `return` before `register_rest_route()` unless a feature flag is set leave no routes
   to attack on default config. Verify with one live anonymous request (rest_no_route 404)
   rather than by reading the permission callback alone.
3. Destructive handlers (DROP TABLE / mass delete) are worth reading even when clean:
   check that the first statement is the gate and that any confirmation control is a
   typed phrase plus capability, not a guessable token.
4. A guard-order flag "statements before first gate" is usually benign setup — but the
   check is cheap and mandatory: read the flagged lines and confirm no write happens
   before the gate. Record each resolution by name so the next pass does not re-derive.

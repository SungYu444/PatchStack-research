# Lessons addendum — 2026-12-22 (pass d297, class-level)

## L-072 — count reconciliation: hook-name strings inside a hook LIST are not registrations
An invariants entry-point count (9 wp_ajax_ registrations) disagreed with the literal
`add_action( 'wp_ajax_` grep (7). The two extras were hook-name STRINGS inside an array returned
by a `generation_hooks()` helper that wires a marker callback onto each hook - data, not
registrations. Generalized rule: when a census count and the literal grep disagree, reconcile
before concluding anything; a hook-name string appearing in a constant list, config array or
remove_action argument reads like a registration to a naive count. The resolution step is to
locate each match's syntactic context (second argument of add_action vs an array element), not
in—to trust either count alone.

## L-073 — capability proof standard on admin-ajax: lift the nonce, then diff the role
A nonce-first refusal proves only the nonce layer. Where a handler checks the capability BEFORE
the nonce (or the nonce comes from a page any authenticated user can be handed), the stronger
live proof is: lift the administrator's nonce value and replay the identical request as
Subscriber and Contributor. JSON 'denied'/'Permission denied' from the handler's own cap branch,
plus the administrator positive control on the same nonce, proves the capability layer itself -
not just the token. Record both the refusal and the positive control in the same evidence set.

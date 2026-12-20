# Lessons addendum — 2026-12-20 (#15, media-folder organizer class)

Worker-grade pass — parent-unverified. Class-level only; no target names, no findings, no PoCs.

1. Fail-open/fail-closed questions are answered by the ELSE branch, not the happy path. A
   key- or token-gated surface reads as hardened if the configured case compares strictly —
   but the security property lives in what happens when the key is absent: `return false`
   on unset makes the gate fail closed; a fall-through to `true` would make the same code
   read as an unauthenticated surface. Always read past the `if` that compares the secret.

2. Order-by injection has two independent closures, and either one is enough: a column
   whitelist, or an order clause that never interpolates request input (fixed clause plus
   PHP-side sorting). Before hunting a query-builder for the order-by class, check whether
   the order parameters reach SQL at all — many listers sort in PHP after a fixed-ORDER
   fetch, and the whole class collapses to a control check.

3. A security-relevant opt-in feature (an extra upload mime, a debug endpoint) is decided by
   where its enabling option is WRITTEN, not by where it is READ. If the only writer sits
   behind a manage_options re-gate, the feature is an administrator-configured precondition
   and dies at the rejection clause — no lab cycle. Resolve the option's write site before
   downloading anything.

4. Advisory actor tiers are free triage data: an advisory naming a low-privileged actor
   proves the free build admits that tier, which pre-clears the admin-only-free-build
   rejection for file-manager-class targets before acquisition.

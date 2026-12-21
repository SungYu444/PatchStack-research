# Lessons addendum — 2026-12-21 (30, class-level; no target names)

## Update 2026-12-21 (II)
- L-058: A token's gate strength is decided by its MINT SURFACE, not its algorithm. A site-salt
  HMAC (hash_equals, fail-closed, no expiry) that is printed into every visitor's page through a
  localize-script config object is a PUBLIC token: any anonymous page load yields a stable,
  never-expiring credential, and the "fix" that introduced it does not separate unauthenticated
  callers at all. Audit rule: for every secret compared in a gate, trace where the secret is
  EMITTED before crediting the comparison; a nonce/HMAC reaching a front-end script config object
  is disclosed to the same actor class the gate is meant to exclude. Companion rule: when a vendor
  security fix adds such a token, re-read the fix as a new surface — the advisory class may be
  "closed" on paper while the fix's own gate is decorative.
- L-059: Rank an integrity-only defect by the VALUE of the object reachable, not by the strength
  of the crossing: an unauthenticated write that can only pollute a bounded, sanitized option
  list, flip scan-state flags, or publish catalog entries whose identifiers were never disclosed
  is below the finding threshold even when the crossing (anon → publish gate) is real. Record the
  design flaw as a hardening note, state both the crossing and the ceiling, and spend no dynamic
  cycle — especially when the reachable state additionally depends on a license/activation state
  the stock lab cannot reach without vendor contact.

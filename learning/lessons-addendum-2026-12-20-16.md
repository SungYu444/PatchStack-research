# Lessons addendum 16 — 2026-12-20 (class-level; no target specifics)

## Lane selection
- A discovery draw built from "recently updated" listings systematically surfaces
  plugins whose HEAD release is a fresh security sweep — the update is often the fix.
  Expect a high rejection rate at the decision-time re-check (in one pass, four of eight
  candidates died on exactly the cooling clause). Give fresh draws a release-age floor at
  draw time, or prefer keyword/never-advised draws, over raw recency-browsing.

## Machine-to-machine outbound pollers
- When a plugin's write authority lives behind a vendor API that the site POLLS
  (outbound), the accepted-class chain dies on the actor clause even when the design is
  genuinely weak: a network position (plaintext transport, downgrade logic, key sent in
  the clear) is not an in-scope web actor, and the poller is inert until an administrator
  configures credentials (default-config clause). Close at triage; record the
  transport-downgrade as a hardening/vendor note instead of spending a lab cycle.
- An actively-downgraded transport (https converted to http on a stored URL) is a
  vendor-note-worthy design fact, not a bounty finding, under this program's actor model.

## Nonce-only gates
- A settings handler with a nonce but no capability check is safe only while the nonce's
  MINT PATH is capability-restricted. The handler's own file can load on every admin
  request; what matters is which page renders the nonce field. Find the mint site and its
  menu/page capability before treating the missing current_user_can as a lead — and read
  any sibling top-level POST block for undefined-variable dead code before scoring it.

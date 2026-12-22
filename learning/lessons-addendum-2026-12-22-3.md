# Lessons addendum — 2026-12-22 (3, class-level; no target names)

## Update 2026-12-22 (III)
- L-083: An OAuth consent form's CSRF coverage is judged at TWO sites, not one: the nonce must be
  MINTED at the consent-screen render for the current user AND re-checked at the POST before the
  one-time server-side state is consumed. A nonce action that embeds an attacker-known value (the
  OAuth state) is still sound only because WordPress nonces bind to the current user's session
  token — the attacker-known state contributes nothing the attacker can mint. The remaining audit
  doors are behavioral, not cryptographic: does anything auto-approve on a re-visit of the callback,
  does the POST re-check the gate before consuming the single-use state (atomic delete before issue),
  and does the code exchange rebind user/challenge/redirect_uri from anywhere attacker-controlled.
  A deliberate Allow click on a nonce-bearing form is the design working; the accepted class needs
  approval WITHOUT deliberate victim action.
- L-084: A prose-format hypothesis ledger is invisible to a register whose index builder parses
  only table rows: a target can close with every row decided locally and still contribute ZERO rows
  to the register (its overrides then warn "match no index row"). Closing ritual for such targets:
  append a compact id/hypothesis/status decision table that projects the same decisions, re-point
  the override line numbers at the table, and re-run the register until the override warning
  disappears — the row count delta (rows added == overrides applied) is the proof the decisions
  actually entered the counts.

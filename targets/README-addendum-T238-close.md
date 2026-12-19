# Target-status addendum — T238 echo-knowledge-base 17.410.3 (CLOSED, sanitized)

- Status: CLOSED — NO ELIGIBLE FINDING. 3/3 hypothesis rows decided at triage (quiz
  XSS: attempt rows carry no attacker free-text; AI chat: registration-time gate on
  default config + write-time sanitisation + external API dependency; view counter:
  integrity-only). Nothing reproduced; register unchanged.
- Surface completion: every AJAX registration gated (nonce + capability via the plugin's
  shared wrapper or an explicit access check); every REST route gated or registered only
  when its feature is enabled; shortcodes render published content with explicit status
  checks. Anonymous probes refused live in the lab.

## Generalized lesson (class-level, no PoC)
AJAX census cells that show a nonce but "no capability check" can be instrument limits,
not gaps: a shared `verify_nonce_AND_admin_permission()` helper performs both checks in
one call, and a gate-order tool counts it as a single nonce statement. Resolve every such
cell by reading the helper before judging the handler; the false "nonce-only write"
reading disappears once the wrapper is opened. Same for registration-time gates: a
nopriv twin whose callback is a dedicated "you are not logged in" guard is a dead end,
not a public surface.

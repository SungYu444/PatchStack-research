# Lessons addendum — 2026-12-22 #18 (pass d300)

Generalized, class-level lessons only. No target names, versions, exploit paths or raw evidence.

- L-079: A positive control for a nonce-gated admin action must obtain its nonce from the same
  print site a real user uses. A nonce minted on the CLI can never bind to the browser session,
  so the privileged control fails while the gates are healthy — that failure is an instrument
  artifact, never a defect. The correct control: fetch the page the real user sees, extract the
  link the plugin itself rendered, and request that link.
- L-080: The refusal differential that closes a gated action is three requests, not two:
  anonymous (expects the auth wall), low role with a forged token (expects the in-handler
  refusal), and the privileged positive control through the real link (expects the action to
  succeed). Two refusals alone cannot distinguish "gate enforced" from "handler dead"; a live
  success on the privileged path is what makes the refusals evidence.
- L-081: Recently-updated discovery feeds cluster candidates with same-day security releases.
  Six of ten same-day candidates carried security-wording changelog heads in one draw; screen
  the full changelog of every finalist at decision time and expect a draw from the update
  stream to decay within hours on a sweep day. Mix lanes; prefer long-stable releases for
  never-audited draws.
- L-082: A wp.org browse response with no explicit field request omits install counts
  entirely, which reads as "no candidates in the band". Request the needed field explicitly and
  print one raw response per endpoint shape before trusting a zero (live-confirmed twice now).
- L-083: A duplication-action plugin whose per-object nonce is printed only behind the same
  meta-capability that gates the action is structurally closed for below-cap actors: the nonce
  actor ceiling equals the action's own capability floor. The residual questions are then only
  the meta-copy channel (bridged no further than the edit cap on the source object) and the
  absence of any user-input query — both answerable from a full read of a small file.

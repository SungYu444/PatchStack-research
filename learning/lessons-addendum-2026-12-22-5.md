# Lessons addendum 2026-12-22 #5 (pass d286) — class-level only, no target names

1. Webhook/IPN handlers that read their own signing key from plugin options must FAIL CLOSED when the
key is absent. A read shaped like `options['group_x']['secret']` with no isset/empty guard degenerates
to verification under an empty HMAC key — and `hash_hmac('sha256', $msg, null) === hash_hmac('sha256',
$msg, '')` on current PHP, so the "verified" signature is attacker-computable. The unset case is the
vuln even when the verification code itself is textbook-correct. Audit question for every
public-by-necessity endpoint: what happens when the secret was never written — is the route still
registered, and does the handler refuse?

2. A security sweep that hardens the DATA sink does not authenticate the SENDER. The sweep fixed the
write function (post-type checks, status whitelists) of the very handler whose authentication could
degenerate to an empty key; the blast radius was constrained but the door stayed open. Sweeps
constrain impact, they do not certify sender identity — audit both sides of a verified-sink handler.

3. Run the negative control IN the vulnerable state. A control that installs a real secret and refuses
the forged request looks identical to a refusal caused by a stale timestamp tripping the tolerance
window — both 400, different meanings. The pair that proves the degenerate case is: forge accepted
with NO secret present, forge refused with a secret present, same clock, same code path. Harness bugs
(stale hardcoded timestamps, state written before a module's load gate runs) produce the same 400 and
one discarded run each; record discarded runs with their causes.

4. Module-gated plugin trees put their load gate at registration time: a CLI eval that flips the
module option and then calls the module's functions in the SAME request still sees the module
unloaded (the include decision already ran). Split setup and use into two requests.

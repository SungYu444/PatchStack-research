# Lessons addendum 2026-12-22 #6 (pass d287) — class-level only, no target names

1. Remediate degenerate authentication FAIL-CLOSED, then prove it with a regression PAIR on the same
lab install: resolve the key defensively (isset + is_array + is_string + non-empty) and refuse with
HTTP 400 BEFORE the verifier runs; the healthy state (real secret present) must keep its byte-identical
verification path. Run the pair as two separate phases with a fresh fixture each and a web-server
restart between them — a patched file behind a stale server process "reproduces" or "passes" at random.
Pre-phase verdict wording is "DEFECT PRESENT", post-phase "PASS"; a pre-phase that refuses is a harness
bug, not a remediation.

2. Mechanism quality does not carry eligibility — the OBJECT class does. A finding can be textbook
sound (unauthenticated, reproduced twice by independent harnesses, negative control, minimal fix) and
still rules-HOLD when the modified object is the plugin's own payment/order record: the rules text
reads that impact as the payment-bypass class, which is gated to the mVDP program. Check the object
against the CURRENT rules text at matrix time; re-fetch the rules page live for every matrix and verify
its clause needles before building on it (the text drifts). Also screen the re-labelling temptation:
re-naming a payment-state write as generic access control does not escape the gate, because the
order-scoped object triggers the same mVDP-only heading.

3. Close rules-fit matrices with the explicit sentence, not a vibe: when every attack path falls under
a named rejection, write "no path avoids exclusions" with the clause names — softened single verdicts
hide which gate would actually fire, and the next pass re-argues the question from scratch.

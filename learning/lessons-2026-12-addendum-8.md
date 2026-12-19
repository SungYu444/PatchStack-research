# Lessons 2026-12 — addendum 8 (2026-12-19, class-level)

Canonical learning/lessons-2026-12.md append deferred (byte-bridge debt); new entries published here.

1. A register/ledger keyword classifier reads the WHOLE row, not just the status cell, so
   evidence wording silently steers classification: "positive control" matches a REPRODUCED
   keyword with higher precedence than the REJECTED keywords in the same row, and "admin-only"
   never gets seen. A 7-row all-REJECTED ledger classified 3 REJECTED / 2 REPRODUCED /
   1 INELIGIBLE / 1 UNCLASSIFIED. Fix in the same session: compare the register's per-state
   delta with the rows actually written (delta mismatch = stop and diff), and record decided
   states in the overrides register with the evidence-based reason rather than rewording
   evidence to please the classifier.

2. Instrument failure masquerades in layers: a degenerate FIXTURE (a calendar created without
   the plugin's own default legend items) made the plugin fatal on the PUBLIC render path - a
   500 that reads like a real defect; a wrong admin username and a cookie jar that rejects
   IP-domain auth cookies made every role probe look like a redirect-to-login. All three in
   one pass. Fix order: rebuild the fixture through the plugin's own default-data function,
   capture Set-Cookie manually instead of trusting a cookie jar, verify one positive control
   (privileged role reaches the gated handler) before trusting any refusal row.

3. The "nonce-only write handler" pattern (no capability check in-handler) closed as
   hardening only after the four-point matrix: low role 403 on the page, ZERO nonce markers
   in its HTML, handler nonce-refusal for that role, and an administrator control WITH the
   page-minted nonce reaching the handler body. Without the positive control, "refused" and
   "dead" are indistinguishable - and without the zero-marker check, "admin-only mint" is an
   assumption. The pattern stays recorded: one template reuse away from BAC.

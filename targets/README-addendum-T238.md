# Addendum — T238 echo-knowledge-base 17.410.3 (2026-12-19)

Canonical targets/README.md append deferred (byte-bridge debt); full row published here.

- T238 | echo-knowledge-base (Echo Knowledge Base) 17.410.3 | vendor: Echo Plugins | ~10,000 installs
- Lane: advisory-history secondary (4 lifetime advisories, all patched, newest 52d: Reflected XSS
  17.311.0, XSS 17.212.0, BAC 16.20.0, POI 11.31.0); head release 17.410.3 (2026-12-16) feature-only
  (AI chat/PRO), no security line; cooling cleared at decision time
- Disposition: OPEN — acquisition + architecture + initial hypotheses complete this pass
  (worker-grade pass, glm-5.3-flash/zai; parent-unverified); no finding claimed
- Surface mapped so far: 241 PHP; 52 nopriv registrations of which 50 are DENY STUBS
  (nopriv twin bound to a "not logged in" die — the whole admin AJAX surface refuses anonymous
  actors; verified live, error die observed) and exactly 2 live public handlers: article view
  counter (public nonce, int-cast postmeta counters, cookie-only dedup — integrity-only) and
  quiz attempt submission (public nonce, answers sanitized, attempt rows built ONLY from stored
  quiz content + int-cast choices — no attacker free-text reaches the stored row)
- AI chat REST surface (start-session with __return_true, send-message, conversations) is
  REGISTRATION-GATED: register_routes() returns early unless the AI chat feature flag is on;
  dynamic probe on default config: 404 rest_no_route. Feature also requires an admin-configured
  collection and an external AI API
- Decisions this pass (3 rows, all at triage, no lab cycle spent): quiz-attempt XSS REJECTED
  (no payload-derived field in the row); AI-chat XSS/IDOR REJECTED (default-config clause +
  validate_chat_session scoping + write-side wp_strip_all_tags + external API dependency);
  view-counter REJECTED (integrity-only class)
- Remaining surface for next pass: 126 admin wp_ajax handler bodies, 68 REST routes, 6 shortcodes,
  guard-order flags (statements before the first gate in frontend-editor handlers)
- Vendor telemetry: wp_remote x6 (AI ChatGPT/Gemini clients + deactivate-feedback); egress
  mitigation applied BEFORE activation (WP_HTTP_BLOCK_EXTERNAL + WP_ACCESSIBLE_HOSTS + scanned ini);
  VDP: none
- Lab: install echo-knowledge-base ACTIVE (WP 7.1.5), PHP_INI_SCAN_DIR export required for WP-CLI
  and start-web on this install; snapshots t238-preact (canonical clean) + t238-active

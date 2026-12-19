# Targets addendum — T239 brave-popup-builder 0.8.9 (CLOSED, 2026-12-19)

- T239 brave-popup-builder 0.8.9 — CLOSED, no eligible finding. 20k installs, no VDP, 8 lifetime
  advisories all patched (newest 51d; sweep 0.8.6-0.8.9 ended 10-28, outside extended cooling).
- Quick-negative-close: 5/5 hypothesis rows resolved at static triage (4 REJECTED, 1 INELIGIBLE),
  anonymous dynamic refusals live-verified (nopriv admin-ajax 0/400 without nonce incl. all-params
  zoho probe; REST 401 rest_forbidden).
- Notable negatives: the submissions storage sink does not exist in the free build
  (save function undefined, class file 0 bytes) — the admin submissions UI reads a store nothing
  writes; load_popup_content carries the fixed status gate (0.8.6-class closed).
- Hardening notes (not findings): stats handlers bump view/conversion meta on ANY post ID;
  zoho_init_token capability condition is precedence-broken (client_id defeats the cap test) but
  dead for visitors behind an admin-app-only nonce and a fixed allowlisted host; non-string form
  values stored unescaped into field settings (future storage/HTML view = the XSS spot).
- Register after closure: targets 248 / closed 242; findings 31 unchanged; ledger 923 rows.

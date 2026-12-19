# Lessons addendum 8 — 2026-12-19 (class-level; pending merge into learning/lessons-2026-12.md)

- An anonymous AJAX handler whose ONLY sink is a call to an external provider (mailing-list,
  webhook, SaaS API) and whose credential must first be stored by an administrator dies twice
  at triage — the external-effect clause AND the default-configuration clause — no matter how
  abusable the provider-side action looks (subscribe-third-party-emails is the recurring shape).
  The readme-plus-code census decides this before any download: trace the handler's sink list
  first; if every sink is remote or behind an admin-embedded secret, close without a lab cycle.
- A credential-exposure fix that moves a secret from block/page markup into a site option needs
  the fix's ORDER read statement-wise at every render site: the option write and the
  attribute-unset are two separate lines, and a code path that renders between them re-exposes
  the secret. Verify unset-before-render in each callback, not just in one.
- Decision-time cooling applies to the APPROVED target too: a release that lands between the
  approval card and the next pass's acquisition (or a changelog only read at acquisition) can
  turn an approved target into a cooling-window rejection — re-check version and changelog at
  acquisition time even when the card is less than two hours old.

# Lessons addendum — 2026-12-21 (30, class-level; no target names)

## Update 2026-12-21 (II)
- L-058: A token's gate strength is decided by its MINT SURFACE, not its algorithm. A site-salt
  HMAC (hash_equals, fail-closed, no expiry) that is printed into every visitor's page through a
  localize-script config object is a PUBLIC token: any anonymous page load yields a stable,
  never-expiring credential, and the "fix" that introduced it does not separate unauthenticated
  callers at all. Audit rule: for every secret compared in a gate, trace where the secret is
  EMITTED before crediting the comparison; a nonce/HMAC reaching a front-end script config object
  is disclosed to the same actor class the gate is meant to exclude. Companion rule: when a vendor
  security fix adds such a token, re-read the fix as a new surface — the advisory class may be
  "closed" on paper while the fix's own gate is decorative.
- L-059: Rank an integrity-only defect by the VALUE of the object reachable, not by the strength
  of the crossing: an unauthenticated write that can only pollute a bounded, sanitized option
  list, flip scan-state flags, or publish catalog entries whose identifiers were never disclosed
  is below the finding threshold even when the crossing (anon → publish gate) is real. Record the
  design flaw as a hardening note, state both the crossing and the ceiling, and spend no dynamic
  cycle — especially when the reachable state additionally depends on a license/activation state
  the stock lab cannot reach without vendor contact.
- L-060: When both install-count sources die together (the plugins API search response returns
  zero/absent active_installs and the new wordpress.org page markup no longer server-renders the
  count), the directory's own REST endpoint still carries both fields: GET
  https://wordpress.org/plugins/wp-json/plugins/v1/plugin/<slug> returns active_installs and
  last_updated for any listed slug. Re-verify one known slug against a second source before
  trusting a batch, same as any scraped figure.
- L-061: A sandboxed WP-CLI core download that dies with ZipArchive errno=28 while df shows gigabytes
  free is a /tmp tmpfs exhaustion signature: the extractor stages under sys_get_temp_dir (a 512 MB
  tmpfs here), not on the big bind mount. Check `df -h /tmp` first, clear stale per-pass scratch
  dirs from /tmp, and only then suspect the research volume; a 400 MB dd write into the bind mount
  succeeding is the control that separates a tmpfs limit from a real disk-full.

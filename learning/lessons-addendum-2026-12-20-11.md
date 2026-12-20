# Lessons addendum 2026-12-20 (#11, T245) — worker-grade pass, sanitized

- **Gate inheritance closes a class.** When every route of a plugin's REST namespace shares one
  permission callback that compares a complete credential pair against a DB row, and file sinks
  additionally confine names with basename + charset stripping, the historical advisory class
  (download/delete, BAC) is closed for every sibling sink at once - verify the gate once,
  attribute it to the whole namespace, and spend no lab cycle re-testing variants of the fixed
  class.
- **Hardened log subsystems outrank the .htaccess-only pattern.** The weak shape is a guard
  file on a GUESSABLE path; when the directory name carries a per-site random hash of practical
  keyspace (62^32) and file names add an HMAC suffix, the server-dependent guard becomes
  redundant defense and the target closes clean. Read for the keyspace before writing the
  server-dependent note.
- **Configuration clause boundary.** A raw echo into front-end JS is a finding only when the
  interpolated value is attacker-influenced; a credential the administrator pastes into the
  plugin's own settings is administrator-authored content - record it as a note and move on.

Counters: 253 targets / 247 closed / 31 findings (28 REPRODUCED, 3 REJECTED).

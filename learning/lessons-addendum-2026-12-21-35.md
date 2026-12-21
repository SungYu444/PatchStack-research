# Lessons addendum — 2026-12-21 (d270, worker-grade)

- L-062 (class-level): PHP 8 does NOT throw TypeError on leading-numeric attacker strings in
  arithmetic ("185/../../x" coerces to 185 with a warning) — a static rejection of a sink on a
  predicted PHP 8 fatal must be confirmed dynamically; classify by first character, not by the
  whole string.
- L-063 (harness): update_post_meta unslashes its input; a clean JSON string with backslash
  escapes loses one escape level on storage and downstream json_decode fails, collapsing
  read-modify-write fixtures to null. Fixtures must reproduce the plugin's own slash state
  (addslashes like $_POST) and verify a decodable read-back in the same process.
- L-064 (harness): draft posts carry an EMPTY slug — by-slug lookups after inserting a draft
  return nothing and downstream capability probes read "refused" for the wrong reason; resolve
  fixture IDs from the insert return value, never by slug.

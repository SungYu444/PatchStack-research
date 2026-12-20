# Lessons addendum 13 (2026-12-20) — class-level, no target-identifying material

- The wp.org plugin API stopped returning `active_installs` in query_plugins and
  plugin_information responses unless the request explicitly carries the field subkey
  (`request[fields][active_installs]=true`). When a discovery screen needs install counts,
  restore the field explicitly BEFORE spending database lookups: a keyword-only screen
  surfaces brand-new zero-install plugins that read like promising never-audited
  candidates and cost a lookup each to disprove.
- The two-week cooling rule fires on the changelog, not just on advisory dates: a release
  whose changelog names security hardening of the exact surface under review is a sweep
  release even when the newest advisory is months old. Read the changelog head at
  decision time, every finalist, before acquisition.
- A lane file's automated fail flags can be wrong in the permissive direction too: a
  "VDP not enrolled" flag does not reject a candidate whose class is standard-scope at its
  install count. Apply the rejection clauses by hand against the class, not the flags.

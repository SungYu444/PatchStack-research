# Lessons addendum 12 (2026-12-20) — class-level, no target-identifying material

- Confirm a read gate is fail-open correctly: prove the handler SERVES a legitimately
  readable object (published positive control) as well as refusing protected states.
  A fresh install may have no default posts — the first "published" id you try may not
  exist, and "Post not found" on a missing id proves nothing about the gate.
- Read-time authorization should key on the post STATUS object (`public` flag) plus the
  password check, not only on `is_post_type_viewable()`: post-type visibility is
  type-level and says nothing about a draft of that type.
- A census flag "NO GATE in first N lines" on a nopriv registration is not a defect until
  the whole handler is read: the gate may sit behind the id normalization, written as a
  combined viewability+readability check.
- A free/Pro split hides whole subsystems: if every call site of a class guards with
  `class_exists` except one, check whether the shortcode/block that reaches the unguarded
  call is itself registered only under the Pro flag — dead code in the free-only build,
  worth one line in the notes, not a hypothesis.
- Match the skill's shipped parser key names exactly; a guessed key returns empty and
  reads as "unknown" (re-confirmed while reading advisory lists).

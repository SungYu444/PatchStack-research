# Lessons addendum 10 — 2026-12-19 (class-level; no target names)

- A `wp_ajax_nopriv_*` twin registered with a bare string callback dies at dispatch when no global
  function of that name exists: the census counts it as a surface, but an anonymous request fatals
  on the undefined function before any plugin gate runs. Read the CALLBACK FORM (array vs bare
  string) of both priv and nopriv twins, and grep the tree for a global function of that exact
  name, before ranking a nopriv registration as a reachable surface.
- A nonce gate whose mint action and verify action differ breaks the vendor's own flow (fail-closed
  functional defect, not a hole). Record the mismatch as a hardening note and answer the follow-up:
  would repairing ONLY the nonce open the gate? When a capability check and a one-time option flag
  sit behind it, the answer is no — the mismatch is a tripwire, not the gate.
- A module file that writes options at include time is a surface only if something includes it:
  grep include/require sites before ranking an include-time writer. Zero include sites = dead code,
  and the option-write census row should say so.
- Theme-companion plugins load one per-theme module keyed to the ACTIVE theme, so the reviewed
  surface depends on which theme runs. Census the union of hook names across ALL modules first
  (sort/uniq on add_action names) instead of reading every module: the shared files carry the
  distinctive code, and a per-module hook outside the repetitive set (customize_register, enqueue)
  is the only thing worth a full read.

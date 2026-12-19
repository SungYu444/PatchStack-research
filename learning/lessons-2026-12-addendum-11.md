# Lessons — 2026-12 addendum 11 (class-level)

- Static-analysis helper scripts that skip conventional directories (vendor/, lib/, node_modules/)
  silently return an EMPTY surface for plugins whose entire tree lives inside a skipped name (this
  plugin ships everything under lib/). Before reading an empty census as "no AJAX surface", copy
  the tree with the skipped directory renamed and re-run, and always cross-check counts against a
  literal grep of the registration calls.
- A plugin whose main file is index.php defeats the standard `<dir>/<slug>.php` liveness probe:
  is_plugin_active answers INACTIVE for the guessed path while the plugin is active. Read the real
  entry file (wp plugin get, or the plugin header) and run the eval-form check on that path;
  never conclude "not active" from the templated probe.
- The read side of a stored-data chain is dead when the WRITE side does not exist: a save function
  referenced behind function_exists() but never defined (and an empty class file beside it) means
  nothing is persisted, so every downstream renderer renders an empty store. Verify the save sink
  is actually DEFINED before spending any cycle auditing how its readers escape.
- A precedence-broken capability condition (cap-test joined with || over parameter-emptiness tests)
  is a real gate defect but is usually UNREACHABLE: check what nonce the handler demands and where
  that nonce is minted — if the mint site is an admin-only script, the broken condition guards a
  handler no low actor can reach. Record the smell, rank by the mint site's audience, and check
  whether the endpoint's fixed remote host and echoed payload could ever matter.
- An outbound handler's guard story must include the DESTINATION: a caller-supplied credential sent
  to a fixed, allowlisted vendor host, with the vendor's answer echoed back, exposes nothing of the
  server's own. No SSRF, no secret disclosure, no state change — not an accepted class, whatever
  the parameter handling looks like.
- A 0-byte class file in a shipped archive is a signal the free build dropped a feature that the
  UI/REST still references: enumerate those references (function_exists guards) — each one is a
  dead branch that explains an otherwise-suspicious admin surface for free.

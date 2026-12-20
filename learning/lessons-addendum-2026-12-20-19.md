# Lessons addendum 19 — 2026-12-20 (class-level; no target names)

- A UA-string bot-detection gate silently voids every automated write test: the stock curl
  user agent reads as a crawler, the handler returns its success status anyway, and the
  table stays empty. Read the skip rules BEFORE the first tracking request and send a
  browser-shaped UA; an empty result that "should" have rows is the signature.
- On a fresh install an option that the plugin always reads through a defaults-merge may not
  exist in the database at all: get_option returns false, and building the new value with an
  array_merge over it fatals. Construct the full default array explicitly when flipping a
  single option in the lab.
- A role-matrix harness that includes a destructive route executes it at every role that
  passes: the admin-row "reset 200" truncated the table mid-run and erased the rows the
  earlier steps had just written. Sequence destructive calls LAST, or exclude them from
  matrices entirely.
- On a plain-permalink lab the path-form REST URL canonicalizes to the home query and answers
  a 301 HTML page (or worse, 200 for POSTs) — always call REST through ?rest_route=; a 200 on
  a POSTed REST path can be the front page, not the handler.
- esc_url with an explicit allowed-protocol array is a strong write-side control: angle
  brackets and double quotes are stripped by its character whitelist, so URL-shaped storage
  fields cannot carry tag payloads even before render-side escaping is considered. Verify
  with HEX() reads of the stored bytes, not with display-level inspection.

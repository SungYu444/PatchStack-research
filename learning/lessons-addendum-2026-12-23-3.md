# Lessons addendum — 2026-12-23 (pass d304)

- L-094 (guard-order NO-GATE is a window claim, not a handler claim): an ordered-gate census that reads
  only the first ~10 statements of each handler flagged 11 handlers "NO GATE" in one census where every
  single one carried nonce + capability checks within the first dozen statements — the flags were pure
  window artifacts, amplified when gates use a delegated helper (perm-check function call) the instrument's
  vocabulary does not know. Never average census and guard-order disagreement; resolve every NO-GATE flag
  with a full-handler read before recording either verdict.
- L-095 (status-attribute flags need a request-input check first): a query-flag invariant that flags any
  get_posts()/WP_Query carrying status-like attributes will fire on HARDCODED argument arrays too
  (post_type/post_status as literal constants inside the plugin). Before spending a canary cycle, read the
  attribute assignment: if neither value traces to request input, the flag is a false positive and the row
  closes without a lab visit.
- L-096 (encode-at-input is a control only until you find the render site): an input-side htmlentities
  over a stored field does not by itself close a stored-XSS lead — a render site that DECODES the stored
  value restores the HTML. Close the lead only after locating every render site: decode + tight KSES
  allowlist (no script/iframe/event attributes, URI attributes protocol-checked) is a valid second control;
  a bare decode + echo is the sink. Record both sites when rejecting the row.

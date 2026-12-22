# Lessons addendum 8 — 2026-12-22 (d289, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## Update 2026-12-22 (VIII)
- L-053: A release dated today is not by itself a cooling rejection — read the
  changelog head first. Only releases whose changelog carries security language
  (fixed/hardened/credit lines) trigger the sweep window; same-day feature
  releases stay processable. On a browse=updated draw most head entries are
  same-day releases, so deciding on the date alone empties the draw by
  construction while deciding on the changelog text keeps the genuinely swept
  ones out and nothing else.
- L-054: A dispatcher whose handlers verify nonces but check no capability is
  harmless only when the nonce is minted exclusively inside templates that a
  capability-gated admin page renders — confirm the mint site's page
  capability BEFORE spending a dynamic probe, and expect the low role to hold
  no valid nonce at all (the refusal then reads as a nonce failure, not a
  capability denial). If any lower-role screen or public page shares the mint
  template, the shape reopens.
- L-055: Filter the draw by install band only after explicitly requesting the
  fields (F-102); then dedupe each new draw file against BOTH the skip list
  and the previous pass's draw files — a recency-biased listing returns the
  same plugins for several consecutive days, and a candidate rejected at
  re-check yesterday re-appears at the head today (cheap skip-list diff at
  draw time, not per candidate).

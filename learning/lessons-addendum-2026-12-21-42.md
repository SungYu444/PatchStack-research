# Lessons addendum — 2026-12-21 #42 (class-level; no target names)

1. An automated guard census can flag a handler "NO GATE" because the first grep
   hit for the callback name is an inline-JS helper that shares the PHP handler's
   name. Resolve the flag at the PHP function definition, not at the first textual
   occurrence.
2. A bare `wp_json_encode()` inside a `<script>` block is a lead only while a value
   it carries can be a string: without the JSON_HEX_* flags, a `</script>` inside a
   value breaks out. Check each argument's provenance first — a `(float)` cast with
   min/max clamps, or a helper that returns only floats and nulls, closes the site;
   record the cast as the control, and keep the pattern (missing HEX flags in script
   context) on the checklist for every future render path.
3. A "decode and re-encode" pass over serialized content is a real escape control:
   when an early encode lacks HEX flags, look for a later decode + flagged encode
   before ranking the lead; the intermediate un-flagged string may never reach
   output (often cached only).
4. A docblock can promise per-user scoping ("own folder") that the implementation
   does not implement (no author filter on the listing). Read the implementation,
   not the doc; if the object is inventory/low-value meta, record a doc-mismatch
   vendor note under the excluded class instead of a finding.
5. realpath containment to the web root still admits wp-config.php and every site
   file. Path containment alone never closes a read lead: state what happens to the
   bytes (parsed as a structured format, numeric extraction only, failure returns a
   basename-only error) — the content fate is the control.
6. Greedy-regex trap of the day: `As of [^:]+: 275 closed` never matches "…T16:38Z:
   275 closed" because `[^:]+` cannot cross the timestamp's own colons — the silent
   no-op read like a successful replacement. Use a character class that includes
   ':' (or a literal replace) and assert the result changed.

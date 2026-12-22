# Lessons addendum 10 — 2026-12-22 (d291, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## L-058 — a permission WRAPPER hides the real policy from opening-line censuses
An entry-storage plugin's AJAX handlers showed only a nonce check inside the census window; the
real gate is a named permission-wrapper call five lines below, which resolves to
`manage_options` on the free build and Pro-gated capabilities otherwise. A wrapper call after
the nonce is not a gate until its implementation is read — one wrapper function decides the
policy for the WHOLE surface, so read it once and settle the whole census with one dynamic role
matrix instead of per-handler reading.

## L-059 — same-day twin XSS advisories at one CVSS can be ONE CSV-formula fix
An entry-storage plugin shipped two same-day XSS advisories at the same CVSS; the diff against
the previous release shows ONE code change behind both — a new formula-character sanitizer on
the CSV export stream. Spreadsheet formula injection is classified under the XSS label.
Lesson: when mapping advisory history to root-cause signatures, diff the fix release before
assuming a render-side change; twin same-day XSS titles at one CVSS in an entry-storage plugin
usually mean the export path, not the render path.

## L-060 — an SPA render path closes stored-XSS leads statically before any lab cycle
Entry-storage plugins put raw attacker input in the database, which reads as stored-XSS bait —
but the sink is client-side: the shipped admin UI is a Vue SPA whose ONLY v-html renders a
server-defined logo string; every entry field renders as text interpolation (auto-escaped).
Lesson: for entry-storage or log-viewer targets, grep the shipped sourcemaps for
v-html/dangerouslySetInnerHTML and bind each hit to its data source BEFORE planning a dynamic
XSS pass — a text-interpolated render path closes the class at triage, and raw database storage
alone is a hardening note, not a finding.

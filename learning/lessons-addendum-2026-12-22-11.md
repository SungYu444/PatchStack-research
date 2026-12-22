# Lessons addendum 11 — 2026-12-22 (d292, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## L-061 — a shipped test bypass in an unloaded class is dead code, not a surface
A user-management plugin's production archive shipped a hardcoded dev/test license key with a
"remove before production" comment. The class defining it is never required or instantiated in
the free build, so the AJAX action it would serve answers `0` (unknown action) to every actor,
and the features the bypass would unlock are themselves nonce + `manage_options` gated.
Lesson: when a bypass-style constant appears in shipped code, settle reachability FIRST from the
loader's require list plus a live unknown-action probe; a bypass inside a never-loaded class with
no security boundary downstream is a vendor code-hygiene note, not a finding — and the triage
class question ("is license bypass an accepted bounty class here?") fails independently.

## L-062 — a probe harness that discards stderr turns a failed precondition into "all gates hold"
A dynamic probe script ran plugin activation with errors discarded and then fired the whole probe
matrix; the activation had failed, every action was an unknown action, and every probe answered
`0` — indistinguishable from a correctly-gated surface except for one empty activation-echo line.
Lesson: a dynamic matrix must ASSERT its preconditions inside the script (plugin active, role
nonce minted, positive control succeeds) and abort otherwise; discard the run's log when an
assertion is added after the fact, and treat a uniform wall of refusals with no positive control
as an unproven result.

## L-063 — scrape a nonce from the plugin's OWN localize variable, not the page's first nonce key
An admin page ships many `"nonce":"…"` JSON keys (heartbeat, other localize blobs); a generic
grep took the wrong one, every authenticated probe answered `-1` (invalid nonce), and the result
read exactly like a working gate. Extracting the nonce from the target plugin's own localize
variable name made the same matrix answer JSON denial messages with a working administrator
positive control.
Lesson: bind a nonce scrape to the plugin-specific variable or field name, and always include a
positive control that exercises the handler AS its intended actor — refusals prove the gate only
when the same script proves the handler is alive.

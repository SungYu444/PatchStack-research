# Lessons addendum — 2026-12-22 (pass d288, worker-grade)

## L-A288-1 · Candidate skip-check must run BEFORE the decision file (process failure)
A discovery-pass remainder table is a snapshot, not an open-targets list. Two candidates in a
week-old remainder had already been closed by later passes; one was selected, decision-filed,
carded and acquired before the miss was caught. Fix (standing): for EVERY new candidate, grep
`state/closed-slugs.txt` AND the slug list of `state/targets-register.json` BEFORE writing any
APPROVE-TARGET file or posting any card — and re-derive candidate lists fresh rather than
carrying remainders across passes. Generalized lesson: any hand-maintained candidate list older
than a few cycles is stale until re-derived; the authoritative open-set is the register read at
decision time.

## L-A288-2 · Layered artifact protection reference shape (export/backup class)
The hardened reference stack for web-root artifact writers, observed intact on a current
release: chmod 0700 reapplied idempotently on every run; compare-contents-not-existence guard
file rewriting (upgrades stale deny rules); Apache 2.4+2.2 + IIS guard files + index.php;
per-site random sub-directory slug seeded via add_option() (INSERT uniqueness as a concurrency
guard); filename patterns with a random segment; executable middle segments re-guarded after a
dot-protecting sanitize_file_name wrapper; temp files unlinked after send; deletes realpath-
confined. Where guard files are server-family-dependent, entropy must live in the PATH; the
residual scenario is then an administrator-configured low-entropy pattern — a rules
line-75 rejection, recorded as a hardening note.

## L-A288-3 · Uniform permission lines are a shape to verify per route, not per file
A clean target had every REST permission callback resolve to the same capability line — one
shared check_permission per controller plus the Abilities registration reusing it, confirmed by
a server-side role matrix (401/403/200 differential). The variant to keep hunting is DRIFT: one
route (often the newest one — a write or install route) carrying a weaker callback than its
siblings. Read every permission_callback, not a sample.

## L-A288-4 · Invariants role matrix instrument gap (new F-entry candidate)
The role-matrix instrument printed bare namespace paths (`/namespace/`) and 404 for every role
including administrator when it could not resolve route-path constants — every row read as
"route missing for everyone". Cross-check: parse-per-route count vs literal call count was fine;
the PATH resolution was the gap. Until fixed, supersede the matrix with server-side
rest_do_request dispatch on the real routes.

## L-A288-5 · Coordinated security releases as cooling-edge signal
A component whose newest advisory is disclosed on its own release day (coordinated disclosure)
looks old by changelog age but young by advisory age — compute BOTH ages at re-check; the
cooling filter runs on the ADVISORY date. Separately: a security sweep followed ~7 weeks later
by a "residual" fix for the same CVE root cause means the class was swept twice — expect it
closed and rank the lane down even when the formal cooling window has cleared.

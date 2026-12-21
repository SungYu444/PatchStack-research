# Lessons addendum 28 — 2026-12-21 (class-level, no target material)

## L-054 — a post-sweep codebase announces itself in five checks, not one
A plugin whose security sweep is ~140 days old reliably shows ALL of: (1) esc/kses at the output
boundary of every rendered attribute, including helpers far from the fixed files; (2) whitelist or
numeric casts on the exact attribute names the changelog names; (3) capability checks inside
handlers that only collect input first — read PAST the input-collection block before judging a
handler ungated; (4) dead branches that look like sinks (variables initialized empty and never set
before the guard) — trace initialization before writing "unescaped sink" into a note; (5) a sink
census with zero raw queries, zero file writes, zero dynamic evaluation. One clean check is a
coincidence; all five together are the sweep's fingerprint, and the correct disposition at triage
is closure without a lab cycle.

## L-055 — the "ungated handler" trap lives at line offset, not absence
A handler whose first visible lines are input collection reads as ungated in a census that caps at
the opening block. The gate can sit legitimately AFTER collection and BEFORE the first side
effect, which is a correct ordering. Before recording "no capability check", read the handler to
its first write; before recording "gated", confirm the nonce's mint context is not printable to a
lower role (a nonce minted only on privileged screens is itself a gate for anyone who cannot load
those screens).

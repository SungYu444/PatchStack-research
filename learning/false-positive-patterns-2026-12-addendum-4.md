# False-positive patterns — 2026-12 addendum 4

Class-level instrument lessons. No target names, no versions, no exploit paths.

## F-22 - a changelog HEAD taken from a feed can truncate before the Security section
The cooling filter searches a 600-character changelog head taken from a discovery-feed row. A vendor that
buried that day's security sweep below feature and improvement entries passed the filter at draw time and
was caught only at decision time when the full changelog was finally searched. A filter is only as good as
the text it searches: security-word filters must run over the FULL changelog (or the head must be long
enough that truncation is impossible), and the draw should report per-row whether its searched text was
truncated. The decision-time re-check is the backstop, not the primary control - if the draw filter had
been correct, the finalist would never have cost two extra requests.

## F-22b - a failed control lookup poisons every subsequent 404 in the batch
A control fetch against a guaranteed-present database entry can start returning error pages mid-batch.
Every 404 read after that point is UNVERIFIED - never record it as "never in the database". Record the
advisory status of any such candidate as unverified, correct earlier records that read a 404 that way,
and stop fetching pages from that site until a fresh control answers.

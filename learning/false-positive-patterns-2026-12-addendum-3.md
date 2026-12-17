# False-positive patterns addendum 3 (2026-12-17)

## F-21 - a freshness filter that contradicts its feed's contract empties the draw by construction
A discovery draw from a "recently updated" stream passed every row through an age filter that
kept only rows OLDER than a threshold. The feed by definition lists rows updated within hours,
so the filtered result is always empty - and the bug that produced all-None ages (a capture
group off by one: minutes read from the am/pm group) was invisible because an empty output
looked like a working strict filter. When a filter empties a feed entirely, first ask whether
the filter's semantics can ever be satisfied by that feed's contract, then verify the filter
returns non-None for a known-format sample row before trusting "nothing qualifies" as a
finding about the candidate pool. Any "0 rows kept" from a combined filter must print the
per-stage counts (raw, age-passed, keyword-passed) so the empty stage is attributable.

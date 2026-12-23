# Lessons addendum 2026-12-23 #4 (pass d308)
Generic, sanitized lessons. No target specifics.

- A vendor "functional" changelog line can be the tail of a security sweep: read the code a
  functional fix touched before treating that engine or file as unhardened.
- In parse→mutate→re-serialize rewriting plugins, the load-bearing control against attribute
  breakout for low-privileged actors is usually upstream (content filtering before storage),
  not the parser's serializer: standards-compliant serializers switch quote delimiters
  correctly (single quotes when the value holds a raw double quote; entity-encoding when the
  value holds both quote types). Prove both delimiter styles before calling rendered output
  unsafe, and decide breakout by parsing the tag, never by regex.
- Registration-time capability gates on REST routes shift the security boundary onto the
  plugin's REST-detection heuristic: whatever decides "this is a REST request" decides whether
  those routes exist at all for that request. Audit that heuristic, not just permission
  callbacks.
- A two-week cooling filter is a duplicate-race filter in practice: two years-quiet candidates
  ranked in one morning both shipped vendor security sweeps the same day. Re-verify the
  changelog immediately before the approval card, not only at selection time.

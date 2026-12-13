# Lessons learned — December 2026 batch, addendum 2

Generic, sanitized lessons appended 2026-12-13. No target specifics, no vulnerability details.

- A hypothesis-ledger keyword classifier scans every cell of a table row, not just the validity cell:
  never begin ANY prose cell with a result word. Observed trap words: "Lead ..." (an inventory noun that
  collides with the status vocabulary; a hyphen still ends the word boundary), "Confirm ..." (a plan verb
  that classifies as a reproduced state), and "Open ..." (the original case). After every closure, compare
  the index row states against the ledger — one stray non-rejected row in a closed target is a classifier
  artifact until read by hand.
- A storage handler that ignores its insert's return value and answers success unconditionally can
  silently drop rows on fresh installs, where its own schema migration has not run yet. When validating
  any write handler dynamically, count the rows after the HTTP 200 before believing the success body —
  a 200 with a success message and zero new rows is a functional defect (false success), and on a fresh
  install it is usually a migration-order gap, not the security property under test.

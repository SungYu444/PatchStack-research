# T247 (draw) — easy-post-submission 3.0.0 — REJECTED at decision-time re-check

- 2026-12-20T01:15Z (worker-grade pass). Drawn from the low-install lane rank 9 (4,000
  installs, has_vdp False, 2 advisories both patched, newest 2026-03-04).
- Rejection reason: 3.0.0 released 2026-12-09 (11 days) with changelog "Security: Hardened
  the submission, editing and deleting of posts" — a security sweep release inside the
  two-week cooling window. The swept classes (submission/edit/delete authorization) are
  exactly the surface the draw was made for; no acquisition, no lab use.
- Note on the lane file: its "VDP not enrolled" fail flag alone does not reject a
  4,000-install candidate with an accepted-class surface (standard scope ≥1,000 installs) —
  the candidate survived that filter override and died only on the fresh-sweep rule.

## Discovery outcome (class-level)
- browse=updated draw (6 pages): 29 candidates in the 5k-100k band, never-in-DB status for
  most small ones. Shortlist reserved for the next pass: xo-security (30k), selection-lite
  (8k), anwp-post-grid-for-elementor (20k), catfolders (6k), jsm-show-post-meta (9k),
  import-users-from-csv-with-meta (70k).
- API change: wp.org plugin/query_plugins responses omit active_installs unless the request
  explicitly asks for it (request[fields][active_installs]=true). A keyword screen without
  install counts wasted 7 Patchstack lookups on brand-new ~0-install plugins before the
  workaround was found — screen install counts FIRST from now on.

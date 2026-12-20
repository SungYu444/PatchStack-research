# Lessons addendum — 2026-12-20 (T247 pass)

## Lesson (class-level, no target names in the general text below)
1. Selection trap — changelog HEAD beats advisory age: a plugin whose newest advisory is
   years old can still be freshly swept if the head release names the defect class in its
   own changelog (and repeats the same fix line across consecutive versions). That is the
   vendor actively re-reading the class; treat it like a 1-day-old advisory and defer the
   whole class, not just the fixed handler.
2. Shortlisting efficiency: with a passing database control, a 404 is a positive signal
   (never-in-database, primary lane), and one request per finalist keeps a six-candidate
   shortlist inside a small request budget; reject on changelog HEAD before spending any
   further lookups.
3. Elementor widget packs as a class: the render surface is editor-authored settings, so
   stored-XSS hypotheses die on the actor tier before escaping is even evaluated; the
   real review question is whether any widget renders NON-editor data (queried posts,
   remote feeds) unescaped, and whether any handler exists outside the widget templates.

# Lessons addendum 23 — 2026-12-20 (class-level, no target names)

- L-046: An entry-point census with a default exclusion list (vendor dirs,
  `lib`, assets) can report a confident ZERO while the plugin's only
  registration sits inside the excluded tree — the zero is a claim about the
  tool's include set, not the surface. Read the exclusion list before
  recording a census NONE, and cross-check every zero with a literal
  grep for the registration call; the grep found the handler the census
  could not see.

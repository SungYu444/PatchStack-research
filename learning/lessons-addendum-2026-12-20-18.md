# Lessons addendum 18 — 2026-12-20

- A write that a low role can trigger is not a boundary crossing by itself: locate the WRITE
  TARGET first. A save-hook path that updates meta on the post being saved is self-scoped by
  construction - the actor already controls that object, and every value it resolves comes
  from public core data. Rank reachability by the target object, never by the trigger's
  privilege floor; the trigger being Contributor-level reads scarier than the effect is.
- Optional server-side fetch features (download-this-URL and import) are Contributor
  triggerable only while an administrator has enabled them, and the import still passes
  through core's MIME/extension policy - the default-config rejection clause closes the row
  before SSRF reasoning starts. Record the option's default from the installer/defaults
  array, not from the settings page markup.
- A database lookup answered with a same-window control pass lets the NEXT pass consume the
  already-saved pages offline: budget one fresh request per finalist for the metadata
  re-check, parse yesterday's captured bytes for advisory history, and re-run the control
  only when a new live lookup is actually spent.

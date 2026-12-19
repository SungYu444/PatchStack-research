# Lessons 2026-12 — addendum 7 (2026-12-19, class-level)

Canonical learning/lessons-2026-12.md append deferred (byte-bridge debt); new entries published here.

1. A package extraction that lands a PARTIAL tree ("Failed opening required wp-settings.php")
   is a temp-filesystem exhaustion signature, not a corrupt download: WP-CLI's ZipArchive
   extractor writes through a temp location, so errno=28 names /tmp (512M tmpfs here), not the
   target disk (16G free). Diagnose by re-running the extractor verbosely and reading the
   errno, and check df on every filesystem in the path before deleting anything. Old pass
   artifacts in /tmp (diffs, archived plugin zips, discovery JSONs) accumulate across a long
   autonomous loop and eventually starve exactly this step; sweep them by age/pattern, keep
   current-pass evidence files.

2. Workflow-flag drift: WP-CLI 3.x 'plugin activate' rejects --skip-update-check as an
   unknown parameter (the flag exists on list/get commands, not activate). When a flag is
   refused the whole command aborts BEFORE activation, and a follow-up eval form then reads
   INACTIVE - which can be misread as "plugin not activatable". Always settle active state
   with the eval form, and treat an unknown-parameter error as "step not performed".

3. Port mismatch reads as "web down": the lab prints the serving port at start-web (8080),
   and probe URLs hardcoded to the default port return HTTP 000 for every request. HTTP 000
   on ALL probes after a successful start-web means re-read the printed URL, not restart the
   server.

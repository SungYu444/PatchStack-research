# False-positive patterns — 2026-12 addendum 5 (sandbox read-only skill mount; parent to fold into the skill table)

| ID | Shape | What it looks like | What to do |
|---|---|---|---|
| F-188 | errno=28 from a full tmpfs, not the disk | wp-cli core extraction during `ctl.sh install` truncates the WordPress tree at a few hundred files with ZipArchive "No space left on device" while `df` shows gigabytes free on / | The sandbox /tmp is a small tmpfs that accumulates pass debris (old archives, discovery JSONs, extracted trees) and wp-cli extraction writes through it. Check `df -h /tmp` and sweep /tmp of scratch from earlier passes BEFORE diagnosing the lab; the install then completes normally |
| F-189 | Worker-asserted bookkeeping that never happened | A push child reports "appended N lines to logs/github.log" but the log has no such lines | After any delegation, verify every bookkeeping claim against the file on disk (grep for the pass timestamp); write the missed entries yourself with an honest NOTE line about the unverified claim |

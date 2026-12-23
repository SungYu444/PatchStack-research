# Lessons addendum — 2026-12-23 (pass d310, worker-grade)

- L-099: an AJAX census can UNDER-COUNT, not only fail to resolve callbacks: registrations made with `add_action(` split across multiple lines (hook on one line, `array( $this, 'method' )` on later lines) parse as 0-2 lines and silently drop out of the total. The count in the census summary is a floor — always bound it with a literal grep for `add_action(` + `wp_ajax_`/`admin_post_` and reconcile the two lists action-by-action before recording a surface as small.

# Lessons addendum — 2026-12-21-46 (pass d281)

L-080: `is_admin()` returns TRUE on every `admin-ajax.php` request. An AJAX registration placed
inside an `if ( is_admin() )` block — including a `wp_ajax_nopriv_*` twin — is therefore LIVE for
logged-out requests, not dead code; the deciding gate is the handler's own nonce/capability checks,
never the registration wrapper. Shape observed this pass: a template-import handler wrapped in
`is_admin()` with both `wp_ajax_` and `wp_ajax_nopriv_` registrations, closed only by its own
`check_ajax_referer` + capability pair. A static map that treats `is_admin()` as an admin-only
boundary overcounts closed surfaces; a census that ignores wrapped registrations undercounts them.

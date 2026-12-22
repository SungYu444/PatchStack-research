# Lessons addendum 17 (2026-12-22, pass d299) — class-level only

- L-077 · Framework-in-plugin surfaces are invisible to the hook-vocabulary census. A plugin that
  ships its own HTTP framework (a routes file, a custom kernel, a vendored router) registers zero
  wp_ajax_ / register_rest_route / admin_post / shortcode matches, and a census over that vocabulary
  reports "no surface". The qualifying signal is structural, not lexical: a `routes/` directory, a
  `Kernel` class, or a dependency-injected controller namespace. Read the routes file and the auth
  pipeline by hand, statement by statement; census instruments do not resolve this shape. Direct-entry
  endpoints (requests served from wp-load.php / index.php re-entry rather than the REST/AJAX APIs) are
  the corresponding blind spot for dynamic probing — probe the entry file with the framework's own
  parameter vocabulary (type selectors, signature parameters), not admin-ajax.php.

- L-078 · A credential-optional request proves nothing about a gate in either direction. When an
  endpoint's entry validation refuses requests that carry no credential at all by falling through to
  a normal application boot (HTTP 200, empty body), that row is not evidence of enforcement or of
  bypass. Re-run the same shape with a deliberately invalid credential: a live abort-gate answers 404
  with its own abort page, which is the only citable enforcement evidence. Also verify the
  plugin-active claim against the plugin's REAL main-file slug (the file whose header WordPress
  parsed), not the assumed directory-name.php — a wrong slug makes is_plugin_active read INACTIVE on
  an active plugin.

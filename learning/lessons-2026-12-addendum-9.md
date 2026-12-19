# Lessons 2026-12 — addendum 9 (2026-12-19, class-level)

Canonical learning/lessons-2026-12.md append deferred (byte-bridge debt); new entries published here.

1. A parser CLI whose --json flag takes an output FILE argument exits rc=2 with a usage
   line when invoked as a bare flag - so a batch lookup script can report EVERY page as
   "not found" while every page on disk is a valid 200 response with a real title. A
   uniform tool-level failure across pages that visibly fetched correctly means the
   instrument, not the site: read the saved page title, then read the tool's usage line,
   before recording any page-level verdict. (Second occurrence of this exact misuse in a
   week - the usage line, not the page count, is the diagnostic.)

2. The "deny-stub nopriv twin" pattern: a plugin registers wp_ajax_nopriv_<action> for
   every admin action, but the registered callback is a shared guard that only dies with
   "not logged in", while a couple of genuine public handlers sit alongside. A census that
   counts nopriv registrations counts pointers to guards, not surface - resolve each nopriv
   row's CALLBACK before reporting an anonymous surface size; when the callback is one
   shared guard name, the real surface is the exceptions only, and the census line for the
   stub rows reads as a single function name, not a handler.

3. A REST surface can be registration-gated on a feature flag: register_routes() returns
   before any route registration when a config flag is off, so every route - including one
   with __return_true - 404s rest_no_route on a default install even though the code ships
   it. Read the top of register_routes() for an early return, and probe the default-config
   install live; a route that only exists under admin configuration fails the default-config
   clause at triage.

4. On a plain-permalink lab, a /wp-json/ path probe resolves to the home query and returns
   the site HTML with 200 - it is the front-controller router speaking, never the REST API.
   Probe through ?rest_route= and treat HTML-on-a-REST-probe as an instrument artifact;
   discard that run's output rather than reading a verdict into it.

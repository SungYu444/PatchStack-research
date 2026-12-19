# Addendum — T237 wp-simple-booking-calendar 2.0.16 (2026-12-19)

Canonical targets/README.md append deferred (byte-bridge debt); full row published here.

- T237 | wp-simple-booking-calendar (WP Simple Booking Calendar) 2.0.16 | vendor: WP Simple Booking Calendar | ~10,000 installs
- Lane: advisory-history secondary (4 lifetime advisories, all patched, newest 612d: BAC 2.0.14,
  XSS 2.0.11, CSRF 2.0.8, SQLi 2.0.7); 2.0.16 = zero-code bump of 2.0.15 (CSS/readme/version only,
  diff of both official zips verified); cooling cleared at decision time
- Disposition: CLOSED CLEAN - no eligible finding; 7/7 hypotheses REJECTED with named controls;
  3 hardening notes recorded
- Surface: nopriv calendar-refresh render (display-args whitelist only, public by design);
  nonce-only write handlers (save_calendar_data, 4x migrate, calendar/legend actions) whose sole
  control is the mint site - every mint lives on manage_options admin pages (subscriber 403 with
  zero nonce markers, verified live); calendars orderby whitelisted, events/legend orderby latent
  (sanitize_text_field, zero dynamic callers); backup cap+nonce, streams to browser; update-checker
  GET actions nonce+user-bound, admin-only mints; iCal hash 19 chars mt_rand/62 alphabet; no REST,
  no admin_post; VDP: none
- Vendor telemetry: update-checker posts site_url + serial to the vendor server; egress mitigation
  applied before activation
- Decision-time rejections this draw: gutena-forms (head security line 2026-12-07, ~2027-01-04),
  testimonial-slider-and-showcase (advisory 12d), appointment-hour-booking (advisory 5d);
  easy-appointments and wpcargo rejected (unpatched advisory on current version / cadence)
- SHA-256 original: aa10ab997be32e52b4da3115d030cd4e5450af05ac912310af211212eae33d3d

# Addendum — T236 mp-timetable 2.4.19 (2026-12-19)

Canonical targets/README.md append deferred (byte-bridge debt); full row published here.

- T236 | mp-timetable (Timetable and Event Schedule) 2.4.19 | MotoPress | ~30,000 installs
- Lane: advisory-history secondary (9 lifetime advisories, newest 2026-05-27; vendor sweep
  2.4.15-2.4.17 export/duplicate/read-events authorization; cooling cleared at decision time)
- Disposition: CLOSED CLEAN - no eligible finding; 6/6 hypotheses REJECTED with named controls
- Surface: edit_posts-gated AJAX dispatcher with per-action nonce + per-object edit_post gates;
  installer nonce + install_plugins/activate_plugins; settings save capability-enforced in model;
  SQL prepared + whitelisted columns; templates escaped; WXR importer unserialize
  allowed_classes=false; no REST, no nopriv, no admin_post; VDP: none
- Decision-time rejections this draw: ajax-load-more 10d, quiz-maker 9d, user-registration 4d,
  wp-user-frontend 3d, simply-schedule-appointments 16d, booking 29d (cooling/pressure)
- SHA-256 original: 2d39adfba4e7ecde8645376f7819f45c5a04d3d5207d03ae96a54af5d7c72f3a

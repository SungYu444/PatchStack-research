# Lessons addendum 12 — 2026-12-22 (d294, worker-grade pass, glm-5.3-flash/zai)

Generalized only; no target names, versions or evidence.

## L-064 — a registration-time gate on `is_admin()` is vacuous for every AJAX handler
A handler pair was registered inside `if ( is_admin() || <premium extension active> )`. On
admin-ajax.php requests `is_admin()` is always TRUE, so both the logged-in and the nopriv twin
register on every site regardless of the premium condition. A registration gate must test the
thing it means to test (an option, a constant, a class exists), never request context that the
dispatch target satisfies by construction.

## L-065 — a nonce minted on a shared core screen is minted for every user who can open that screen
An admin-ajax handler was nonce-only at the endpoint; its nonce was localized inside the generic
admin enqueue block that fires on `post.php` / `post-new.php` for ANY post type. Any role that can
open the post editor (Contributor and up) therefore receives a valid nonce for a plugin action
it was never meant to call. The endpoint's real protection turned out to live one layer deeper
(the option-writer's own `edit_posts` check), which read like a capability gate but admits roles
out of the program's actor scope. When triaging nonce-gated endpoints: find the MINT SITE first,
ask who can load that screen, and check whether the deeper check is a primitive capability that
maps wider than the intended actor.

## L-066 — key-material fallbacks and key/salt sharing are two separate hardening notes
An encryption helper derived both its key and its salt from one constant, with hardcoded fallback
strings when the constant is undefined. Two distinct weaknesses: (a) the fallback reverts to
public constants — reachable only on a misconfigured install, so a default-config triage clause
applies; (b) using the same secret as key AND appended salt halves the scheme's design even on a
healthy install — a scheme-quality note that is reportable nowhere but worth recording.

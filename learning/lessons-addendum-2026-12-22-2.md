# Lessons addendum — 2026-12-22 (2)

- L-082. Plugins that bridge an ability/task registry to an external protocol (MCP,
  agent transports) are boundary amplifiers: the transport inherits the WEAKEST
  permission_callback in the whole registry, including abilities owned by other
  plugins. Enumerate every registration's permission_callback against its execute
  side effects statement by statement, and treat a permission callback that ignores
  the operation's object as a refactor hazard (defense-in-depth note), not a live
  gap — the real exploit needs the inline check to be absent, so verify it is
  present before spending a lab cycle. Audit the protocol's own consent/CSRF layer
  separately: a consent screen whose only CSRF defense is the OAuth state parameter
  may allow one-click victim approval, which is an account-takeover class for
  privileged roles.

Source: static census of an MCP-transport plugin during an open investigation; no
target-specific material. Worker-grade pass (glm-5.3-flash), parent-unverified.

# Lessons addendum — 2026-12-21 (pass d276) — class-level, no target names

## L-074 — A missing guard in a sibling query builder is a hardening note, not a finding
When a vendor fixes an injection class in one data-layer builder (whitelisted
orderby/order, id-list parsing before IN() interpolation), scan the sibling builders
for the same guard. A builder found WITHOUT the guard is only a lead: trace every
caller of the unguarded path. If every user-input caller sanitizes the values before
the call (absint/array_map), the sink is unreachable and the record reads
"guard-consistency gap" with the caller list as the control. The sibling scan finds
the pattern; the caller trace decides the class.

## L-075 — Actor tier comes from the nonce MINT location, not the handler body
A handler whose body shows nonce verification and no capability check is not
therefore reachable by a low role. Locate the wp_nonce_field/wp_create_nonce call for
that action: if it is printed only inside a view registered with a manage_options
menu capability, the only actor that can hold a valid nonce is an administrator, and
the handler is dead for every lower role (the admin-footer keep-alive exception does
not apply unless the nonce is printed sitewide). Confirm with one anonymous request,
and grep for a second, weaker registration of the same action before closing.

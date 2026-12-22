# Lessons addendum — 2026-12-22 (pass d285, part 4)

Class-level lessons only. No target names, no versions, no PoCs, no raw evidence.

1. Hook-FAMILY census before any "no visitor surface" closure. Entry-point censuses that grep
   the literal `wp_ajax_` / `admin_post_` / `register_rest_route` names report a clean surface
   when a plugin registers through a different hook family entirely — e.g. a host platform's own
   AJAX endpoint (`wc_ajax_` under WooCommerce: delivered to any actor, no core nonce) — and
   dynamic names (`add_action( 'wc_ajax_' . $event, … )`) hide it from a literal grep too.
   Before closing a plugin as ungated/empty, enumerate the hook families the host platform adds
   and grep each family for BOTH the literal name and the quote-dot concatenation pattern, and
   treat a static invariant tool's "0 entry points" as a claim about the instrument's family
   list, never as a surface measurement.

2. Gate asymmetry with a non-disclosed capability is a hardening note, not a finding. When one
   action in a family omits the ownership check its siblings perform, measure two things before
   ranking it: (a) whether the object's secret parameter is ever rendered, linked, or logged to
   anyone but the owner (a stranger-facing page that renders `none` still leaks nothing), and
   (b) the entropy of the fallback generation path as well as the primary one. Non-disclosed +
   CSPRNG means the missing gate has no reach; record the asymmetry for the vendor, close the
   row, and spend no lab cycle.

3. A hash derived from public inputs is safe ONLY in the role it plays. Public-input hashes
   (site URL, template name, counters) are acceptable when they key cache entries or
   change-detection hints for the visitor's own client, and unacceptable the moment any
   comparison gates data or actions. Establish the comparison sites before recording the design
   as safe — the same hash value is one refactor away from becoming a gate.

# Lessons addendum 17 — 2026-12-20

- An instrument only sees what it parses: a hypothesis ledger written as prose bullets was
  invisible to the index builder (which reads markdown table rows), so "all rows decided"
  counted text the register never ingested and closure counts looked stable while rows were
  missing. Write records in the format the consuming tool parses, and re-run the tool after
  every edit, comparing row counts before and after.
- A handler's registration line existing is not the same as the handler being live: read
  where its init/registration function is CALLED. A helper initialized only on a rare
  warning path (old PHP plus a legacy extension) registers nothing on any default install -
  the surface is conditional, and the default-config rejection clause applies. The flip
  side: when such a helper IS live, a nonce localized on an every-page admin script hook
  is printed to every role, so "a nonce is checked" is not "a gate exists" without asking
  who can obtain that nonce.
- Host-plugin-mediated surfaces (shipping methods, payment gateways, widgets) often
  register no inbound endpoint of their own: every request path runs through the host's
  framework and its capability model. Before spending a lab cycle, count the plugin's own
  registrations with a literal grep; zero inbound handlers closes the target on the static
  read, and anonymous probes against an unregistered action only exercise the host.
- Draw-time filters belong in the draw, not only in the review: screening a lane that
  systematically serves just-swept plugins burns one decision request per row on rows that
  a release-age floor applied at draw time would have excluded for free.

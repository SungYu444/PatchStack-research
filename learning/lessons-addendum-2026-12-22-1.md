# Lessons addendum — 2026-12-22 (1)

- L-081. Attribute-breakout leads need the render-site actor resolved BEFORE ranking: an
  unescaped value echoed into an HTML attribute is a stored-XSS candidate only if the
  render site shows one user's stored value to a DIFFERENT user. First trace where the
  rendered record comes from — a form that prefills the CURRENT user's own stored record
  (lookup keyed on the current user id) renders a user's own data back to that same user:
  self-XSS class, not a finding. The write-side sanitizer matters too: sanitize_text_field
  strips tags but KEEPS quotes, so the missing esc_attr is real defense-in-depth debt —
  record it as a hardening note, not as a reachable cross-user sink.

Source: static triage of a booking plugin's checkout form during a clean closure; no
target-specific material. Worker-grade pass (glm-5.3-flash), parent-unverified.

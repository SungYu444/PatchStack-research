# Lessons addendum — 2026-12-21 (28+1, class-level; no target names)

## Update 2026 12 21 (I)
- L-056: A public API can drop a metadata field without notice: the WordPress plugins API
  (both `query_plugins` and `plugin_information` responses) returned `active_installs: null`
  on every row while every other field stayed intact — an install-band filter built on that
  field silently filters the whole draw to zero and a draw script "succeeds" with 0
  candidates. Fix: never gate a draw on a single metadata source; when the primary field
  reads null on rows where the value is known non-null, treat the source as changed, fall
  back to the product's public page HTML (a stable secondary), and verify the fallback
  against one row with a known value before trusting it.
- L-057: Vendor-bundled "marketplace/upsell" AJAX installers are a recurring dangerous shape:
  install/activate/deactivate handlers registered both authenticated and nopriv, gated ONLY
  by a static action nonce, with NO capability check, while the nonce is minted only on the
  host's own administrator-only settings screen. By construction the gate holds, but the
  safety is one screen away from breaking: any host plugin that prints that nonce on a
  lower-privilege screen (or drops the screen check) converts it into Subscriber →
  install-and-activate arbitrary plugins. Fix: treat shared vendor AJAX installers as a
  portfolio-wide signature — census the nonce MINT sites, not just the handler gates, and
  re-check every host plugin of the same vendor for where the nonce is printed.

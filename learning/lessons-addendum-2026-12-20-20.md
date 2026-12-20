# Lessons addendum 20 — 2026-12-20 (class-level)

- A gate plugin whose guarded object is enforced by core anyway cannot yield an
  accepted-class finding from a gate bypass. Check WHO owns the real boundary before
  spending a hypothesis: if the plugin vanished, would the boundary still hold? A
  WooCommerce checkout-forcing plugin's gate is a UX funnel — core's own
  guest-checkout setting rejects anonymous orders at process_checkout() whenever it is
  disabled, so a wc-ajax-order bypass equals core default behavior, not a crossing.
  Record the functional note for the vendor instead of a lab cycle.

- Ledger-classifier shape (F-99): the status-cell scanner walks cells left-to-right and
  takes the FIRST status-shaped cell — a BOUNDARY cell that begins with a word the
  pattern eats ("Open redirect via …", "Pending state …") hijacks the row and the
  verdict column is never read, so a decided row lands INVESTIGATING while looking
  decided. Fix: start every non-Status cell with a non-status word (boundary cells lead
  with the boundary name, plan cells with "Plan:"), start the Status cell with the
  verdict word, and after every ledger edit diff the per-row (id, state) list — never
  just the totals.

# Lessons addendum — 2026-12-21 (36)

Generic, sanitized lessons. No target specifics, no vulnerability details.

## F-105 — a style-element innerHTML sink is NOT dismissed by "innerHTML never executes scripts"
The script-execution ban on innerHTML covers `<script>` elements only. Content injected
after a `</style>` break-out inside a style element's innerHTML parses in the fragment
"in body" mode, and `<img src=x onerror=...>` DOES fire. When judging a client-side CSS
sink, the dismissal requires showing the break-out PRECONDITION (the byte sequence that
closes the RAWTEXT context) cannot exist in the stored content — not that script tags are
banned. A sink rejected on the blanket premise is an untested sink.

## L-065 — for any sink fed from post_content block attributes, test core kses FIRST
WordPress filters `wp:` block-comment JSON attribute values through kses on every save by
a user without `unfiltered_html`: it decodes the JSON (including \uXXXX escapes,
CASE-INSENSITIVELY), runs the HTML filter over the decoded values (disallowed end tags
removed, handler attributes stripped), and re-encodes survivors with \uXXXX escapes. Both
the literal-tag payload and the \u-escape bypass die there; only tag-free text survives.
One contributor-caps insert plus a parse_blocks read-back settles the question before any
client-side work is spent.

## L-066 — custom block comments need the `wp:` prefix to parse at all
`<!-- myns/myblock {...} -->` without the `wp:` prefix parses as freeform HTML
(blockName null), not as a block — a fixture that omits the prefix produces a false "block
not rendered" and can mask a real sink. And parse_blocks returns freeform gaps as entries
with blockName null: locate the target block BY NAME, never by fixed array index.

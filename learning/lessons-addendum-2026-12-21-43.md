# Lessons addendum — 2026-12-21 #43 (class-level; no target names)

1. A vendor sweep can ship as a named server-side gate CLASS shared from the Pro
   build (its header often cites the Pro issue that introduced it). Before hunting
   parameter-controlled file paths in a generation/export route, check whether the
   parameters pass through such a gate that server-decides every name and folder
   element — the whole unauth-write class collapses to reading that helper.
2. `dangerouslySetInnerHTML` inside a bundled React admin dashboard is a pointer,
   not a lead: resolve every `__html` source. Hardcoded static benefit strings are
   inert; the lead exists only where attacker-controlled data reaches `__html`.
   Unsanitized storage is a design note unless an unescaped render site exists.
3. A per-post REST upload gate (nonce + edit_post on THAT post) is sound only when
   name, directory AND content policy are ALL server-decided — extension must be
   byte-sniffed through the core filetype-and-ext check with a forced mime map.
   Read all three sources before ranking a Contributor-tier upload lead.
4. An endpoint whose looked-up identity is the SERVER's own egress address (an
   external IP-echo service) cannot be turned into SSRF by request parameters;
   resolve where the host/identifier originates before ranking SSRF leads.
5. One escaping-hardening line inside a feature changelog release is not a security
   sweep; the cooling window triggers on batches of gate-class fixes or consecutive
   security releases. Judge, and record the judgment, rather than pattern-matching
   the word "security" in any changelog line.
6. A guard census that resolves callbacks by NAME can miss handlers registered with
   concatenated hook names in vendor lib files (prefix constants). After the census,
   grep the lib directories separately for `add_action( 'wp_ajax_' .` and read the
   three or four handlers it finds — they are often nonce-gated per-user options.

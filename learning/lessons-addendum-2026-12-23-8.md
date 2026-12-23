# Lessons addendum 8 — 2026-12-23 (pass d313)

Class-level lessons only; no target names, versions, findings or PoCs.

## L-102 — an enqueue-time nonce minted for every logged-in user moves the gate question downstream
When an admin-page script localizes a request nonce unconditionally (not under the page-hook
condition), every logged-in user — including the lowest role that can reach wp-admin — can hold
a valid nonce for the handlers that check only that nonce. "Nonce + no capability" is then not
automatically a finding: judge the PAIR, not the handler alone. The handler is safe exactly
when (a) its own body performs no write (JSON builder over server-side registries, transient
cleanup), AND (b) every nonce it mints for the requester unlocks only endpoints whose effective
gate is a capability the requester lacks. Walk the chain from the JSON the handler returns to
the endpoint that consumes it before recording either verdict.

## L-103 — a vendored library's bulk-action handler may check only CSRF; the page render is the real boundary
The same task-list library shape recurs across plugins: a bulk install/update/activate function
whose own body verifies only the bulk-action nonce, while the only path that invokes it is an
admin-page callback registered under a theme/options capability. Reading the library function
in isolation overstates the surface; reading the page capability understates nothing — the
effective gate is the least-privileged step in the chain from request to side effect. Locate
every caller between the HTTP entry point and the write before attributing a capability.

## L-104 — same-day changelog wording decides a draw, not the release date
A functional-only release on decision day leaves a candidate selectable; two security-worded
lines in the same release start the cooling window that day even when the plugin's advisory
history is five years clean. Read the changelog of the exact version at the decision-time
re-check — never the plugin's advisory age alone.

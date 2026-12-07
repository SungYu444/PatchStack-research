# False-positive and instrument patterns (read first at every cycle start)

Each entry is a way our own tools or harness have produced a wrong answer. When a result matches one of these shapes, check
the instrument before recording anything.

| ID | Shape | What it looks like | What to do |
|---|---|---|---|
| F-01 | Lab router swallows path probes | A directory URL returns the home page with status 200 | Treat server-configuration questions as unknown until reproduced on the real server software |
| F-02 | Plain permalinks | An unknown path answers a canonical redirect, not a 404 | Produce genuine 404s with a missing post id and confirm the 404 flag |
| F-03 | Application passwords on plain HTTP | Every line of a role block shows the anonymous status | Compare with the anonymous block line by line; dispatch under the user server-side instead |
| F-04 | Validation before permission | 400 for every role | Proves nothing about authorization; send valid input |
| F-05 | Nonces are user-bound | A nonce minted on the command line never verifies in a browser session | Prove the capability line server-side; record the nonce layer as tested by refusal only |
| F-06 | Truncated reads | A page scan reports that a footer element is absent | Read the whole page |
| F-07 | AJAX action placement | A JSON request to the AJAX endpoint returns `0` | Put the action in the query string |
| F-08 | Census blind spots | "No registrations found" for a plugin that has them | Cross-check with a literal grep; read concatenated hook names, namespaced callbacks and multi-line registrations by hand |
| F-09 | Route-detector call forms | Parsed route count below the literal call count | Handle quoted, variable and class-constant namespaces, short arrays and the REST server method constants; never trust "no REST surface" |
| F-10 | Empty command output | A lookup prints nothing and reads as "no row" | Explain the emptiness first (a serialiser failing on binary bytes is one cause) |
| F-11 | Raw output carrying credentials | A compact application-password token in a transcript | Revoke at once, scrub without restating the value, verify, disclose |
| F-12 | Impact taken from a worker's summary | "Returns the full object" without a measured body | Re-run the request and read the body |
| F-13 | Secure cookies on a plain-HTTP client | A session-bound check never validates | Fix the test client; record it as a harness detail |
| F-14 | Upload polyglots renamed by core | A stored name differs from the sent name | Read the stored filename from disk before ranking |
| F-15 | Hash computed before the last append | A recorded hash differs from the file | The orchestrator's re-hash is authoritative |
| F-16 | Same-line heuristics | A clock call in an expiry argument, or a hash that also contains a random source, flagged as weak key material | Read the line; refine the rule |
| F-17 | Worker-model output accepted as verified | A clean closure or a reproduced defect from an automated pass | Worker-grade until the parent re-verifies live and in code; audit one in five clean closures |
| F-18 | Stale notes and staging copies | A resume pointer to a note that does not exist; a repo file published from an old copy | Read the newest files; take repo content from the remote or the pass's own staging directory |
| F-19 | Status vocabulary drift | Ledger rows that no classifier can label | Use the lifecycle states; an unclassified row is one to read by hand |
| F-20 | A job left the lab web server running | The server is up although no pass is active | Check lab state before any web-server command; stop it and record it |

## Repeated false-positive sources in reasoning

- Calling a second accepted credential form a downgrade without comparing guessing cost with and without it.
- Reading a handler as unguarded because its body has no capability check, without reading where it is registered.
- Reading a handler as guarded because a nonce is checked, without asking who can obtain the nonce.
- Treating a random filename as a finding without enumerating where that name can leak.
- Treating a simulated precondition as a demonstrated one.

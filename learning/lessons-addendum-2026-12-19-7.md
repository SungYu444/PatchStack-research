# Lessons addendum 7 — 2026-12-19 (class-level; pending merge into learning/lessons-2026-12.md)

- A plugin's REST submit route can enforce a media type: a 415 "unsupported media type" is a
  content-type guard, not an auth wall. Browsers always submit multipart/form-data; a lab client
  that sends urlencoded bodies gets the guard's error and can misread it as a closed route. Send
  the request in the shape the code reads, and when the real form carries no nonce field for
  anonymous visitors, do not POST an empty nonce parameter either — a present-but-empty token
  can trip the framework's cookie-nonce check on a request that would otherwise pass.
- A "link you followed has expired" reply right after extracting a fresh token means the
  extraction, not the session: check the extracted token's LENGTH against the format before
  reusing it, and never reconstruct a token from displayed output — capture the full match into
  the variable and print only a length. Discard the failed run's output rather than counting it.
- Target hypothesis ledgers must be written in the register builder's table format; prose-format
  rows are silently not indexed and the register then undercounts (verify the index row count
  grows by exactly the number of rows written after every ledger change).

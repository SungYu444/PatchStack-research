# Lessons learned — December 2026 batch

Generic, sanitized lessons from the research program. No target specifics,
no vulnerability details — these transfer to any plugin audit.

## Program-level
- Re-read the bug-bounty program's CURRENT rules text before every submission
  decision; programs revise acceptance and rejection lists silently, and triage
  goes by the live text, never memory.
- A real, well-reproduced vulnerability is not automatically a submittable one:
  acceptance categories carry conditions ("with demonstrated impact", "full
  control over path and extension") and rejection lists override accepted
  types. Map every attack path to clauses before deciding.
- Writing "proven" vs "not demonstrated" explicitly in a report is both more
  honest and more likely to survive triage than implying impact you did not
  exercise.
- A reviewer on a different model, given evidence only and no conclusions,
  reliably finds things the primary investigator cannot (harness artifacts,
  overstated claims). Budget for that review on every candidate finding.

## Lab and harness
- Lab harnesses can silently swallow probes: a front-controller router hands
  every directory request to WordPress, so a "directory listing disabled"
  result from the built-in server says nothing about real Apache/nginx
  behaviour. Know what your harness actually did before citing a result.
- When a random filename is the only barrier protecting a secret, enumerate
  where that name can leak (logs, REST metadata, HTML, listings) before
  claiming the path is exploitable — and expect Attack Complexity: High
  rejections if no leak vector exists.

## Plugin security patterns
- Plugin hardening can expose the plugin's own secrets: adding a sandbox that
  confines lower-privilege users to a directory, while an administrator-facing
  feature stores credentials in that same directory, turns the sandbox into an
  exfiltration path. Audit where new security boundaries put NEW files.
- Credential-handling code should be checked for revocation: storing a key
  locally and deleting it on rotation does not revoke it at the provider.

# Pattern library (generalised; no target names, versions or exploit paths)

Each pattern: what to search for, where to look, how to validate in the lab, the control that usually defeats it, and the
eligibility note. Use it to turn a target's advisory history and our own ledgers into hypotheses (variant search).

| ID | Class | Search signature | Where to look | Lab validation | Usual defeating control | Eligibility note |
|---|---|---|---|---|---|---|
| P-01 | Information disclosure through query flags | A shortcode or block attribute named like a post status, a permission mode or a post type, in a file that runs a WordPress query | Shortcode and block renderers; page builders | Render as the anonymous visitor with canary objects in every state | Whitelist to public values; force the readable permission mode | Usually unpublished titles and identifiers: low-impact, held |
| P-02 | Secret stored inside a lower-privilege sandbox | A credential or key file written under a directory that a role-restricted feature can browse | File-manager class plugins, cloud connectors, integrations | As the low role, read the object through the feature's own reader | Store outside the sandbox, or deny the path to the role | Accepted when the object is a key or secret and impact is demonstrated |
| P-03 | Authorisation that exists only at registration time | A dispatcher with a nonce check and no capability check; a return placed before the handler registration | Main plugin bootstrap, initialiser files | As the low role with a lifted nonce, expect refusal; grep for a second registration of the same action | Capability check inside the handler | Any second registration under a weaker condition reopens it |
| P-04 | Storage paths hidden from literal search | Constants defined in a loop over an array | Configuration and constants files | Resolve through the loader, then run the stored-artifact census | Nothing: this is a reading technique | — |
| P-05 | Server-dependent protection of stored artifacts | An access rule written only when the server family matches | Backup, export, cache and log writers | Derive the path: stored random value, salts plus time, or a guessable absolute path plus time; check name guessability | Random directory or file names; protection that does not depend on the server | Needs a leak of the path to matter |
| P-06 | Keys that are not secret or not stable | Hash arguments built from the clock alone, or only from public inputs such as callback names and parameters | Nonces, tokens, machine-to-machine endpoints, download links | Establish secret and stable separately; find who can mint or compute it | A random source inside the hash; a stored random value | Predictable key: what the holder can do decides the class |
| P-07 | Machine-to-machine endpoints exposed to everyone | A no-privilege AJAX or REST registration meant for a remote service | Keep-alive, telemetry and licensing modules | Send the request without the key; then ask what a key-holder could do | Constant-time comparison of a long random key; a narrow function whitelist | Impact is bounded by the function list behind the key |
| P-08 | Backup and export artifacts in the web root | Writers into the content directory; download by direct URL or through a PHP read | Backup, migration, export, database tools | Name-entropy check, then an anonymous fetch by name | Non-enumerable names; a capability check on the download path | Accepted class when the object is a backup or SQL file |
| P-09 | Archive extraction on restore or import | Extraction code reached from an upload or a stored archive | Restore, migration, import, staging | Reachability by role first; extraction safety second | Registration-time or in-handler capability check | Admin-only extraction is not an eligible class |
| P-10 | Deserialisation sinks | Unserialize on stored bytes | Options, meta, caches, imports | Trace from the write site and its encoder before judging | An encoder that can only produce strings | Object injection only if the bytes can carry an object |
| P-11 | Role-scoped REST routers | A plugin's own REST router with per-object roles | Project, workspace, team and membership plugins | Build the route-to-permission table statement by statement; check the free-build feature matrix | Per-object permission callbacks | Role-level control failures are hardening unless the object is sensitive |
| P-12 | Verification tokens with a small entropy budget | Short numeric or hexadecimal keys for e-mail or account verification | Registration and membership flows | Compute the entropy budget and the throttling | Long random keys with attempt limits | Brute-force class: excluded |
| P-13 | Self-grant through a settings handler | A profile or settings update that writes a capability-like value | Membership, support and ticketing plugins | Name the key that core or the plugin reads as a privilege; test that a value survives | Core discards malformed capability values; plugin-side whitelists | Privilege escalation only if a real privilege key survives |
| P-14 | Restriction bypass through a builder or debug flag | A query flag or constant that disables a protection when set | Content restriction and maintenance plugins | Check how the precondition is established in reality | The flag only set by a real builder session | A simulated precondition is not a demonstrated one |

## How a variant pass runs

1. Take a pattern and a code lineage: one vendor, one plugin family, or plugins that share an engine or SDK.
2. Search for the signature with the invariants harness and a literal grep; list every hit with its file and line.
3. For each hit write a 12-field hypothesis row, including the control that may defeat it.
4. Validate in the lab as the lowest actor that can reach the surface.
5. Record the outcome under the lifecycle: reproduced, rejected with its control, ineligible, or held.

## Findings from a first corpus scan

- P-01 appears in several audited plugins. The meaningful subset is a status attribute in a file that runs a query; the class stays low-impact unless a route to sensitive objects appears.
- P-03-shaped dispatchers and P-05-shaped protections were all examined in their own cycles.
- The first version of the key rule flagged clock values used as expiry arguments and hashes that also contain a random source; the rule now looks only inside the hash arguments.

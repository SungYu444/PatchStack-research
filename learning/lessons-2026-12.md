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
- A tool that under-reports is worse than no tool: a census script that silently
  skipped one common code shape produced near-empty surface inventories for a
  string of targets. Cross-check every automated count with a dumb literal
  grep, and make tools list what they could not parse instead of dropping it.
  When a tool defect is found, write the pointer list for re-checking past work
  in the same session — and say plainly which earlier conclusions leaned on it.
- A parked loop is a defect, not a resting state: every resume job completed,
  an empty board and no scheduled fire means nothing will happen until someone
  re-arms it. Re-arming is part of the work, not an afterthought.
- Inherited notes written by a cheaper model are hypotheses: re-read every cited
  file in the parent before building on them, and record which of their
  statements held.
- A nonce printed for every logged-in user proves nothing either way. Ask who
  the handler is registered for — registration order can carry the
  authorization — before asking what the handler checks.
- Read the whole page before declaring something absent: a truncated fetch will
  "prove" that a footer script is missing.
- A constant defined inside a loop is invisible to a literal define search;
  resolve it through the file that loads it.
- A "control failing" verdict can be a wrong URL format, not a refusing site:
  when the known-good control returns 404, retry the alternate documented
  endpoint format before declaring every advisory status unverified, and correct
  the records that were downgraded on the failed control.
- "Never in the vulnerability database" is two facts, not one: zero lifetime
  advisories (a lane signal) AND no disclosure channel — VDP flags cannot be
  verified, so access-control findings on ordinary content are likely
  unprocessable there. Record that before spending a lab cycle, not after.
- A candidate whose newest changelog entry names a security fix resets the cooling window even when the vulnerability database's newest advisory is months old: database disclosure dates lag the vendor's own changelog by weeks. Read the changelog itself at decision time - a release labelled "security update" that fresh means the class is behind a live sweep, whatever the database says.
- An EMPTY changelog on a brand-new release is unreviewable from metadata alone: diff the shipped archive against the previous release and read the whole diff before trusting the new version as clean - a same-day release can still carry gate changes, and "no notes" can mean "nothing checked".

## Lab and harness
- Lab harnesses can silently swallow probes: a front-controller router hands
  every directory request to WordPress, so a "directory listing disabled"
  result from the built-in server says nothing about real Apache/nginx
  behaviour. Know what your harness actually did before citing a result.
- When a random filename is the only barrier protecting a secret, enumerate
  where that name can leak (logs, REST metadata, HTML, listings) before
  claiming the path is exploitable — and expect Attack Complexity: High
  rejections if no leak vector exists.
- On a plain-permalink lab an unknown path is not a 404: it resolves to the
  home query and answers a canonical redirect. Markers must ride a genuine 404,
  and "nothing was logged" can be an artefact of the lab rather than of the
  plugin.
- Application passwords do not authenticate over plain HTTP. A test block
  labelled with a role that returns the anonymous status code on every line is
  the anonymous block in disguise; compare blocks line by line. Dispatch under
  the user instead. Parameter validation runs before permission checks, so a
  validation error proves nothing either way.
- Never let raw command output reach a transcript. If a credential leaks into
  one: revoke it at once, scrub with a pattern that does not restate the value,
  verify nothing remains, and disclose it in the report.
- Empty output from a helper that serialises results can mean the serialiser
  failed on non-text bytes (a packed binary column), not that no row exists.
  Treat unexplained empty output as a failure to explain.
- A driver script's own crash can skip its cleanup step; run cleanup as a
  separate, idempotent step and verify the end state explicitly.
- When the sandbox cannot block network egress and a plugin ships raw-curl
  telemetry, block the WordPress HTTP API in the site configuration before
  activation and remove TLS trust for curl through an additional scanned ini
  file; state plainly which egress remains unblocked.
- An "activation succeeded" line is not activation state, and the reliable eval
  check is only as good as its basename: derive a plugin's main file from its
  plugin header (or the stored active_plugins option), never from the directory
  name — a guessed basename makes the check silently answer "inactive" for an
  active plugin.
- A REST nonce scraped with a generic nonce JSON key regex is usually the WRONG
  nonce (heartbeat and other admin nonces use the same key shape): every
  authenticated call then answers `rest_cookie_invalid_nonce`, which reads
  exactly like a broken session or a cookie-flag problem. Scrape
  `createNonceMiddleware( "..." )` specifically, and prove the session works
  against a core route before probing plugin routes.
- curl treats brackets in a query string as URL globs and fails the request
  silently: the probe prints an empty status while a shared output file still
  holds the PREVIOUS request's body, and the stale body passes for a fresh
  result. Use `curl -g` for bracketed URLs, give each probe its own output
  file, and re-run any anomalous row alone before recording it.
- A static route inventory is not the live surface: routes registered inside legacy or conditional code paths never register on a fresh install. Verify the map against the live REST index before closing, and remember argument validation answers 400 on a missing or invalid nonce BEFORE the permission callback surfaces - a 400 is not gate evidence; prove the permission line with valid per-user nonces and read the role differential (403 vs 200).
- A keyword classifier that reads a verdict cell falls back to matching the WHOLE row when the verdict cell exceeds its length cap, so an incidental word elsewhere in the row (a function name containing a status keyword) flips the recorded state without any error. Keep verdict cells short, start them with the verdict word, and after editing rows compare the rendered state counts with the previous run instead of trusting a clean exit code.
- A changelog line crediting an external reporter is a security-fix signal even when it reads like a bugfix (integrity validation, cascade cleanup): date every release before applying the discovery cooling window. When the source-hosting log is bot-walled, the plugin distribution endpoint's archive headers carry each release's Last-Modified date - one HEAD request per release, no scraping.
- A REST request object's third constructor argument is ATTRIBUTES, not query or body parameters: a test matrix built positionally sends empty requests that answer route-not-found or anonymous codes. Build requests with set_param, and verify one known-good call before trusting a whole matrix.
- A DOM-insertion or content-injection feature renders nothing into empty fixture content: generated placeholder posts give the insertion engine no paragraph to attach to, and the absence reads as the feature being dead. Fixtures must carry the real structure the feature's engine needs (paragraphs, terms, media) before any negative result is recorded - and re-read the raw HTML region before crediting a match to the feature, because sibling platform output (navigation links, listings) can carry the same strings as the target's markup.
- A status picker that scans table cells returns the FIRST cell carrying a status word: a hypothesis lead that opens with one ("Open redirect ...") is read AS the verdict, and a verdict cell over the length cap falls through to a joined pseudo-cell whose classification depends on whatever words survive - it can land correctly by luck and silently flip on the next wording edit. Keep leads free of leading status words, keep verdict cells short with the verdict word first, and read the rendered per-row states (not the ledger text) before closing a target.

## Plugin security patterns
- Plugin hardening can expose the plugin's own secrets: adding a sandbox that
  confines lower-privilege users to a directory, while an administrator-facing
  feature stores credentials in that same directory, turns the sandbox into an
  exfiltration path. Audit where new security boundaries put NEW files.
- Credential-handling code should be checked for revocation: storing a key
  locally and deleting it on rotation does not revoke it at the provider.
- Second-order sinks start at the row key: read how a log or dedup table keys
  its rows (path only, or path plus query) before judging visitor influence. A
  path-keyed row lets any visitor bump its counter and overwrite its
  last-seen metadata — an integrity class that is rarely eligible.
- "Sanitised at capture" plus "escaped at every render" closes stored-content
  leads: check the capture helpers, each render path (server-side widgets,
  compiled front-end bundles for raw-HTML bindings, e-mail content type) before
  spending a lab cycle.
- An inherited access level named "any" can still be safe today (another gate
  in front of it) and unsafe after the next role change; record it as a
  hardening note rather than a finding.
- A shipped default that sends every missing page somewhere else (a soft 404)
  is behaviour worth noting for the site owner, not a security defect.
- A key derived from the current time changes on every request, and a key
  derived only from public inputs (callback names, parameters) is predictable.
  Before reasoning about what a key protects, check that it is secret and stable.
- Status-like shortcode parameters must be whitelisted to public values, never
  passed through: a framework's data layer can strip non-public states for
  unprivileged viewers on some query paths and skip the check entirely when a
  wrapper function passes an explicit status list. Test the rendered page as
  the anonymous visitor, with canary objects in every state.
- A block editor UI whose fields serialize into a shortcode string inherits
  every shortcode flaw by construction; audit the generated string, not just
  the render path.
- When a refused request reports "missing headers" although the client sent
  the header, check for a falsy header value first: PHP treats the string
  "0" as empty, so a probe using timestamp 0 reads as header-stripping.
  Re-send with a well-formed value before concluding the transport ate it,
  and expect the distinct refusal codes (expired vs. invalid signature) to
  prove the signature layer actually ran.
- A document/bulk-export feature that writes artifacts under a random-token
  subdirectory can still leave an aggregate archive at a CONSTANT file name
  one level up, protected only by an .htaccess it wrote for Apache. The
  random token then guards nothing for that file: on servers that ignore
  .htaccess, the archive's URL is fully guessable until the cleanup job runs.
  Audit the whole artifact tree by name entropy, not just the per-document
  paths; record server-dependent exposure as code-derived, never reproduced.
- A free plugin archive can carry signature-verified remote-site handlers whose dispatcher is registered only in a paid add-on: nothing in the free build ever calls them, so they are dead weight, not attack surface. Before treating any remote-facing handler as reachable, grep the SAME archive for the dispatcher registration (nopriv or otherwise) — shared code across SKUs means presence is not reachability.
- A request-signature scheme that binds no timestamp or counter permits indefinite replay of any captured request; when the traffic capture is itself the only barrier, record Attack Complexity honestly instead of inflating the impact tier.
- A delivery endpoint (download, export, print, thumbnail) must re-apply every visibility filter its sibling read and list endpoints enforce, and the object-to-parent binding is a different check from the visibility filter. When a per-object privacy flag hides an object from the list and the single-object read but a sibling endpoint streams the bytes to anyone who passes the shared coarse gate, the leak is real and the 404-versus-200 differential also enumerates valid ids. Audit every byte-emitting endpoint against the full filter set of its siblings, not only against ownership binding.
- A content-context template binding in a compiled front-end bundle cannot be exited by input that was tag-stripped at save: element-content `innerHTML` sinks only execute markup, so quotes alone are inert. Before spending a lab cycle on dozens of framework-internal sink occurrences, separate app-level bindings (which name domain fields) from vendored runtime internals, check whether any caller sets the library's raw-content escape hatch, and verify the save-side sanitiser strips tags — a count of sink occurrences is not an exposure estimate.
- A bundled background-processing library registers its batch handler for logged-out visitors too — that is a pointer, not a surface. Read the gate order inside the handler: when an idle-state check (process lock, empty queue) sits in front of the nonce check, an anonymous probe answers a trivial running/not-running oracle while the actual batch work stays bound to a nonce minted in the initiating administrator's session. Confirm reachability by sending the real anonymous request and reading which gate refused it.
- A keyword classifier that picks a status cell by scanning table cells falls back to the first short cell (for example the actor column) when a row carries no status-worded cell, and invents ghost unclassified rows. Give every ledger row one explicit verdict cell that starts with a status word, and after any ledger-format change compare the rendered index total with the ledgers themselves.
- A guard-verification claim can invert on PHP operator precedence: the not-operator binds tighter than the string-concatenation operator, so an expression like `! file_exists( $dir ) . '/suffix'` is ALWAYS a truthy string and the guard-write branch always fires - the exact opposite of the naive "condition never true" reading. Run the expression standalone with the interpreter and read its truthiness before writing a hypothesis row about a missing guard.
- A run of clean closures from one selection lane is a property of the lane, not of the hunt: when a discovery lane closes several targets in a row with nothing to report, its qualifying signal has been consumed. Demote the lane for a while and draw from the other lane instead of reading a clean streak as either "no advisory history means no value" or "history means exhausted".
- A role matrix that dispatches the real callback for the privileged cell executes the real handler: a build or delete route can crash the run or perform real work mid-matrix. Give the privileged cell a safe read route - the permission callback is shared by every entry - and prove the capability server-side instead of firing side effects.
- An add-on that registers everything on its parent plugin's ready-hook has NO surface in a lab without the parent, and an empty `requires_plugins` header does not mean standalone - some gates read the parent's own version constant instead. Before mapping an add-on, locate the parent gate in its main file (a plugin-active check plus a version compare feeding an early return), install the parent in the SAME lab install, activate the pair, and re-verify active state - otherwise the map will honestly read empty and the closure will rest on an artifact of the missing dependency.
- An impersonation or "login as" feature protected by a user-bound nonce is gated by the capability check behind it, never by the nonce: any low-privilege account can mint a valid nonce for itself, because nonces bind to the user and not to the capability. Prove the real gate server-side for every role (and the self-target case), and record the nonce layer as tested by refusal only.
- A dynamic-name admin-ajax router can be verified live without minting its nonce: send a logged-in low-role request without the token and the router answers its own 403 JSON, while an unregistered action from the same session answers core's bare zero - a differential that proves registration and the per-request gate together. An anonymous zero alone cannot distinguish "registered and refused" from "never registered", so build the logged-in control before closing a router as gated.
- WP-CLI's update-check opt-out is command-specific, not a global: `plugin list --skip-update-check` is accepted while `plugin activate --skip-update-check` fails parameter validation with "unknown parameter" on the same phar. Activation itself performs no update check, so run it without the flag; keep the flag on list commands only, and don't read a parameter error as a broken phar or lab.
- A security release can fix a credential-storage defect by REMOVING the feature instead of relocating the secret: the artifacts the previous version already wrote stay on disk through the upgrade. Check every fix release for upgrade-time migration or cleanup of its own prior artifact directories - and treat an asymmetry (a sibling legacy directory got a cleanup function, the sensitive one did not) as a signal the exposure survived the fix.
- A control user inherits the lab's earlier grants: a role the fixture setup granted in a previous experiment makes the "non-granted" control succeed, and a succeeding control reads like a bypass. Re-read the live grant configuration before trusting any control; discard the run, fix the instrument, and re-run the whole sequence rather than explaining away one anomalous row.
- Different actor tiers can map the same tree to different roots: the privileged volume may be the site root while the restricted one is the uploads directory, so a control using the restricted-relative path 404s for the administrator for a reason unrelated to the gate under test. Resolve each actor's root before recording a control refusal as expected.
- An upload handler that empties its target directory before writing (a one-key policy) explains fixtures vanishing mid-test; read the handler's own cleanup before attributing a disappearance to an upgrade or to another actor.
- A per-command pre-hook deny-list is only as complete as its command table: when a sensitive shared or per-user store is protected by command-specific hooks (open, read, download, paste, duplicate, restore), enumerate the connector's FULL command set - including archive, export and bulk zip-download commands and rename/delete - and check each against the same object before ranking a missing hook as a gap. A volume-level access-control callback is a second layer that usually covers the missed command, so a bind-layer gap is a hypothesis only while that layer can miss the same path; check the second layer before spending a dynamic test.
- An explicit-reference render path is a different surface from its sibling auto-insertion path even inside one plugin: the auto path hardcodes public status while the attribute path re-reads any object id with no status or permission filter, so a published page can disclose draft and private titles, permalinks and excerpts to anonymous visitors. Audit each render path against the filter set of its siblings, not just against escaping.
- An options-import feature that unserializes an uploaded backup file is object injection by shape but sits below the bar while its only gate is the highest capability: note it as hardening material (an allowed_classes deny) instead of spending a dynamic cycle, and re-check the gate before reusing the note, because a fix that adds a lower-role import flow turns the same sink into a finding.
- A constructor that runs on every request and phones home for region or license detection with no stored result makes a blocking outbound call on every page view until one response persists a flag - a site-wide latency and availability behavior wherever the endpoint is unreachable. Record it as a performance note rather than a finding, and when a target's census claims no remote calls, count constructor-time and hook-time requests, not only render-time ones.
- A nonce-only action endpoint is not automatically a low-privilege hole: a nonce value that only ever renders inside capability-gated UI (admin-bar nodes, a dashboard widget) IS the missing capability, so the reachable actor tier is the minimum capability across the nonce's print sites - enumerate those before ranking an actor.
- A nonce minted in a CLI context can never bind to a browser session (the CLI-side session-token parse yields an empty token): a harness refusal at a nonce-gated endpoint may be the harness, not a gate, and a CLI self-verify of the mint proves nothing about HTTP. Prove nonce behaviour inside the real request, and compare diagnostic values pairwise - "equal" can be the same field extracted twice.
- A role's legitimate single-object link can carry a nonce whose action is shared by sibling privileged actions in the same endpoint branch: if the branch checks the nonce per ACTION rather than per operation, a low-tier link doubles as a ticket for the privileged operation. Scope nonces per operation, or re-check capability at the action endpoint for every branch the shared nonce can reach.
- A plugin whose entire REST surface is registered through one wrapper class (gate-helper
  methods instead of inline permission callbacks) is invisible to route inventories that grep
  literal registration calls: the inventory finds the wrapper, not the routes. Treat the wrapper's
  own gate helpers as the real gate table, and verify the map against the live REST index. The
  same shape is an opportunity: one shared permission factory (a hardcoded capability closure on
  every registered ability) can cover a whole machine-to-machine surface correctly - check the
  factory once instead of each callsite.
- A parameter-validation refusal (400) on an admin route always fires before the permission
  callback: it proves nothing about the gate. Re-send the type-correct body over real HTTP and
  read the 401/403 differential before ranking any actor tier.
- An output filter that replaces a core-built link with a raw helper's return can look like an escaping regression and still be a no-op: core may already interpolate the same raw value at the same sink slot, with the underlying field tag-stripped at save. Compare the plugin's output with what core would have emitted at that sink before crediting a delta - and a filter-only plugin (no endpoint, no storage, hooks that only remove or re-render output) can be closed on a full source read plus that core-sink comparison alone.
- A residual authorization gap left open by a vendor's security sweep is placed, not guessed: download the ADJACENT official archive versions around each security release and diff them - what the fix actually added (a nopriv registration removed, a cap gate added to a bulk path) decides whether your residual is the same advisory re-reported (duplicate, reject) or a shape the fix never touched. The diff is also the honest disproof for a "the fix missed it" claim.
- A per-post nonce is itself a per-post authorization: when a handler's only object-level check is a nonce minted per object ID, the reachable actor for any object is the minimum role that can see a PRINT of that object's link - admin list tables scope rows to the actor's own posts for roles without the edit-others capability, so the missing edit-capability check on the original object can be unreachable in every stock configuration. Rank that residual ineligible with the print-site enumeration on record instead of calling it an authorization bypass.
- Ledger Lead cells must not open with classifier words either: "Hidden", "Missing" and other lead phrases read as status vocabulary and turn the row into a ghost unclassified entry even when the Status cell is well-formed. Start every Lead with a neutral noun (the object or the mechanism) and keep the verdict word only in the Status cell.
- A candidate whose changelog head says "Security:" inside the cooling window is rejected on the head line alone, but the honest record needs the diff: pull the ADJACENT official archive versions and diff them to see the sweep's actual scope - the diff proves whether the release was a broad sweep (whole class closed, lane race) or a one-line fix, and protects a feature release carrying a small security note from a false-alarm rejection.
- The register classifier has no keyword for a not-pursued decision: a ledger row decided as out-of-scope reads UNCLASSIFIED (read-by-hand) from its text alone, whatever the Status cell says. Record such rows in the ledger-overrides file (state, reason, decided-by) and re-run the register, then verify every row's generated state - an override that matches no row is warned, not fatal.
- Status cells carry the same classifier hazard in the opposite direction: the word "held" (or "hold") anywhere inside a REJECTED status - even as ordinary prose ("the instance is code-actor held") - outranks the reject keyword and silently flips the row to HOLD in the generated register. Re-read every generated row state after editing a ledger, and keep hold/held vocabulary out of reject statuses entirely.
- An export/backup job's cleanup step is often gated behind a filter or option that defaults to false: the artifact then outlives the job on every stock install. Read the wrap-up/cleanup call site statically before planning a dynamic probe - the filter default settles the persistence half of a web-root-artifact hypothesis without the lab, and a vendor exclusion list that hides the plugin's own debug or backup files from the EXPORT does not protect the job's main artifact from direct URL access.
- Decide an action endpoint's actor tier by enumerating every wp_create_nonce MINT site for its identifier, not by reading the handler's gate: an identifier minted only inside a server-side dispatch body, never rendered to any browser role, leaves the endpoint statically dead for every client role even though the endpoint itself has no capability check. Grep all mint sites, resolve each print site's capability gate, and take the minimum reachable role.
- A token's advertised tool list is not an authorization map: an MCP-style transport can accept every request at its permission layer and still be safe, because each tool call re-enforces a per-tool capability against the user account the token binds to, and a tool that declares no capability inherits the base class's default. Before ranking token-scope escalation, locate the per-tool capability check, resolve which account the token binds to and what the check does when that account is deleted, and read the base-class default — a surface that greps as "no capability check" can carry its entire gate in one shared factory method, and a key-owner-chosen allowlist decides only what is offered, never what is permitted.
- A lab controller command that stops or restarts the shared listener is a GLOBAL operation: a snapshot taken for one install stopped the web server another pass was using, because the freeze step kills the single port regardless of which install you name. Before any controller subcommand (snapshot, restore, verify-reset, install, stop), list listeners and running delegations, and treat "the port is free" as "someone may be mid-pass without a listener". If you stop a foreign listener, restart it for the SAME install and disclose the collision window in the report.
- A vendor's parser fix can be superseded within one major line by a full rewrite: the release after a vendored-library security fix may delete the vendored subtree entirely and rebuild the feature on a core HTML parser (attribute-value escaping on every write, name-syntax guards, style-text sequence escaping). When hunting sibling sinks after a fix delta, diff FORWARD to the current release first and audit the rewritten consumer's output path - the old library's other call sites may no longer exist, and "files the fix never touched" can include files that no longer exist.
- A head release with no changelog in readme.txt and no changelog section in the distribution API is not an un-auditable release: many plugins keep CHANGELOG.md inside the archive itself, and the previous release's archive diff dates every change even when no changelog exists at all. Before rejecting a same-day release on "cannot check security wording", download the previous version, diff the trees, and read the in-archive changelog - the cooling-window decision then rests on evidence instead of absence-of-evidence.
- A bounded restart window on a shared listener is only safe if the foreign install is restored EXACTLY: before stopping the shared port, capture the running master's full environment and command line (an inherited scan-dir or worker-count variable changes behaviour invisibly), do the work, then restart the SAME install under the captured environment and health-check it before closing the window. A five-second disclosed window beats a ten-minute outage, and a restart with default env is a silent configuration change.

- A stored-XSS hypothesis against a React dashboard dies at the render audit: grep the APP chunks (not just vendor) for dangerouslySetInnerHTML, innerHTML assignment, __html, document.write and srcdoc, and verify each vendor hit is bound to a static string before conceding the class - component libraries legitimately inject static CSS through dangerouslySetInnerHTML, and their presence alone is not a sink.
- A validation flow that flips its consumed/single-use flag BEFORE comparing the answer is fail-closed, not fail-open: every wrong guess destroys the challenge, so neither flag reuse nor per-hash brute force survives. Read the ORDER of the flag write relative to the comparison, not just the comparison operator.
- Zero wp_schedule/cron-hook hits plugin-wide completely answers "can an unauthenticated path trigger this feature at init time": with no scheduled hook there is no unattended trigger, and the feature can only run through its (gated) manual entry point.
- Verify a claimed "file does not exist" with a find over the ENTIRE working copy before re-basing any code pointer on it: a pass note re-based an audit pointer to two other files because the cited task file "did not exist" - it existed all along and the original citation was correct, sending the next pass to the wrong place. Record the exact check command in the note, and treat a pointer re-base as an edit to the hypothesis row, not a side note.
- A framework router's middleware alias with an argument (nonce:admin) can read like a capability gate while the middleware class ignores the argument entirely - the only registered middleware verified a nonce. Read the middleware registry and the handle() signature, not the route line, before ranking what a route group enforces; and check the framework's REST permission fallback (a group with no permission() call registers permission_callback __return_true, i.e. anonymous) before trusting a "small REST surface" to be gated.
- A plugin whose whole admin app sits behind ONE shared nonce is admin-tier only if every print site of that nonce is admin-gated: enumerate the localize/enqueue sites (screen-scoped early returns, menu capability, metaboxes, editor sidebars, front-end embeds), resolve the free build's access-capability filter default, and take the minimum reachable role - the same print-site rule as per-post nonces, applied to a single app-wide token.
- An admin-post handler whose only gate is a nonce rendered on a capability-gated screen carries no gate of its own: the upgrader/file path can execute with no explicit current_user_can inside the handler, so the entire defense is the nonce's print-site enumeration. Treat such a handler as administrator-only ONLY after listing every wp_create_nonce mint/print site for its action string, and record the missing explicit capability check as a hardening note - one template leak or REST-echoed nonce away from a lower-role package-install trigger.
- An unprepared '%s' placeholder inside a literal $wpdb->query() does not error and does not match: the statement compares against the literal two-character token, silently deletes nothing, and a "cleanup" step built that way leaves orphaned rows in its companion table on every run. When a delete flow has paired cleanup statements, verify each one actually went through prepare() - a placeholder that stays literal reads as success (query returns 0, no false) and the orphan effect only shows as accumulated residue.
- A JSON feed whose payload is a message string built server-side by concatenating stored user input into an HTML fragment is a complete stored-XSS chain when its client inserts that string with a raw-HTML call: display-shaped fields become markup the moment the consumer calls .html()/.append()/innerHTML. Read the consumer's insertion call before treating a display string as safe, and grep the producer tree for the ABSENCE of escaping helpers.
- A nonce on a public feed does not make the feed private: a nonce minted into every front-end page via a localization array is held by every visitor, so it proves the handler is not CSRF-able, never that the actor is authenticated. Resolve the reachable actor from who can READ a mint, not from the handler's nonce check.
- The real-data path of a dual-mode feature can sit behind a non-default administrator setting while the default renders fake demo data: record the precondition honestly in both the reproduction plan and the rules-fit, and confirm which mode a store must run before ranking reachability.
- A content-restriction plugin that spreads one access decision across a dozen filters (queries, feeds, REST, excerpts, comments, menus, blocks) is safe to close only after the SINGLE verdict function behind them is read fail-closed - every filter that recomputes its own answer instead of routing through the verdict is where divergence bugs live, and a sibling path missing an integrity check its twin carries must be judged by the DIRECTION of its error (over-hiding is a functional defect, exposing is a finding).
- A front-end self-grant form (join this group, claim this role) terminates wherever the grantable object set is bounded by ANOTHER user's capability set: read who can place the form, whose capability bounds what it grants, and whether the grant key resolves only from the clicking user's own storage - a membership write reachable by any subscriber is enrollment by design, not privesc, when all three hold.
- A vulnerability-class fix built as a validator gate is closed only if EVERY handler calls it: sweep all registrations (shortcode hooks, block render callbacks, widget callbacks, template-part filters), not just the file the advisory names - sibling registration paths added to the validator's input set by the same sweep are the diff that proves the class closed.

- A settings-import branch with no nonce or capability check of its own can still be fully gated by the host application's save flow: the plugin only hooks a framework event that fires inside a capability-checked admin request path. Trace who CALLS the handler before ranking a missing gate as a lead, and record any remaining hygiene gap (a client-supplied MIME choosing the import parser) as an admin-tier hardening note instead.
- A census line reading CALLBACK NOT FOUND deserves a full-file read: refactors leave live registrations pointing at methods that no longer exist, and invoking such an action fatals. That is a functional defect on an admin endpoint, not a security boundary issue - verify the method's absence over the whole file before recording it.
## 2026-12-10 — audit lessons from a static quick-negative

- A combined same-line guard `! current_user_can(...) || ! wp_verify_nonce(...)` is invisible to census tools that record only the first gate token. A census cell that reads "nonce-only" is a pointer, not a fact: read the exact line before ranking a nonce-only handler as a lead, and reconcile every census count with a literal grep (the same handler often registers both priv and nopriv forms).
- `admin_enqueue_scripts` runs for ANY logged-in user loading any admin page, so an admin nonce localized on that hook is minted for Subscribers too. "Nonce minted in wp-admin" never means administrator-only; the capability check inside the handler is the only actor binding.
- A web-root artifact class that matches a past advisory can be the vendor-documented residual of that advisory's own fix (deny-all .htaccess plus an admin warning is the shipped remedy for Apache-only exposure). Diff the current design against the fix that shipped and against the vendor's own exposure-detection code before writing it up: a known residual is a duplicate, not a finding. Server-dependent protection questions stay UNKNOWN off the real server software.
- A nopriv WebAuthn login endpoint whose nonce is minted on the login page (identical for every logged-out user) is not weak by that fact alone: one-time random challenge transients deleted on read, hash_equals challenge compare, origin and rpIdHash checks, and signature verification against the STORED credential public key are the actor binding. Hardening notes that remain: a feature toggle that gates only the UI leaves the endpoint live, and non-empty allowCredentials responses distinguish usernames with registered credentials (enumeration class).
- A same-day security-fix release does not always show in the advisory database yet: the advisory DB page can lag the plugin directory by a release, so read the CURRENT wp.org release's changelog HEAD at approval time, not the DB page's latest_version — a "Security:" fix line in the head release rejects a candidate whose advisory history looks fully cooled, and a DB page reporting an older latest_version is a stale-read signal, not a freshen of the decision basis.
- When one HMAC secret authenticates two message spaces (an identity assertion to a browser and a data-lookup request to a server), the spaces must be provably disjoint by construction, not by hope: a user can register an address shaped like another message format (e.g. `<timestamp>.<victim>`), obtain a signature over it through the legitimate flow, and replay it against the second consumer. Bind each message under its own fixed prefix, and check disjointness against every CONSTRAINT the verifying side imposes (a range-checked numeric timestamp that always leads with a digit is what makes an alphabetic prefix sound). The shipped fix documents itself: read the fix's own docblock for the historic root cause before re-deriving it as a new hypothesis.
- A plugin that offers an abilities-API or MCP surface binds actors at the ability's `permission_callback`, not at the transport: verify each `wp_register_ability` permission resolves to a capability (and a default-off write toggle) at registration time, and remember application-password mintability only matters when a permission callback lets the actor through.

## 2026-12-11 — register hygiene

- A hypothesis ledger written in prose sections instead of the parser's table format is not an
  error: every row is silently skipped and the register total does not move. Compare the
  register's hypothesis total before and after adding any ledger — an unchanged count on a
  ledger that should add rows is the skip signal. Write ledgers only in the parser's accepted
  row shape, and re-run the register after a format fix to confirm the delta.
- Audit-order lesson (2026-12-11): in plugins with a centralized router, read the SHARED permission callback before any per-endpoint hypothesis - one function can settle every route at once (observed: a single callback admitting only administrators closed ~70 routes for low-role actors before any handler was read). Companion: a feature whose settings gate defaults to disabled has no live surface until an admin opts in - record that precondition before hunting, it changes the attacker tier of everything behind it. Also: a bundled AI/MCP or OAuth server inside a utility plugin is its own trust-boundary diagram (transport routes, token endpoint, grant store, per-channel authorization) - map it as a separate actor, never fold it into the plugin's admin surface.

## 2026-12-11 — gate-census callback resolution

- An ordered-gate census that resolves array callbacks by METHOD NAME alone can cite the wrong file when two classes in one plugin define a same-named private method: the "no gate inside window" flag then points at a helper that legitimately has no HTTP gates, while the real registered handler sits elsewhere with its full gate chain intact. Confirm the resolved file contains the method the add_action registration actually names (read the registration's own class for array callbacks) before reading gates into - or dismissing - any flagged handler.

## 2026-12-11 — dependency-dormant surfaces and position-keyed decisions

- An empty `requires_plugins` header and no version-constant gate can still hide a dormant surface: a plugin wired its REST route and admin-ajax handlers inside the parent commerce plugin's init action, so without the parent installed the probe reads "no route registered, every action unknown" — a matrix that mimics "handlers not registered". Install the runtime dependency and re-probe before recording a surface absent, and keep the pre-dependency run as the control row: it becomes free evidence of dormant-by-default instead of a discarded mistake.
- Decisions keyed by (target, line number) break silently when an addendum shifts the parser table below them: the register's "override matches no index row" warning is the only signal, and the rows flip to unclassified. Re-key after every edit above keyed rows, or key to stable hypothesis IDs instead of file positions.

## 2026-12-11 — render sinks vs write paths

- A stored-input hypothesis that reproduces at the READ endpoint can still be nothing: a fixture written through the ORM bypasses the application's save flow, so the raw payload in the feed proves the render sink, not the reachability. Read every attacker-reachable write path statement-wise (checkout POST, storefront REST API, account address save) and drive the payload through the actor's real flow before calling a stored-input finding reproduced; when every write path runs a tag-stripping sanitizer and the sink sits in element content, the class is closed and the reproduction was a simulated precondition.
- A plugin's JSON route can answer with a JSON string CONTAINING JSON (the body's first decode yields a string): a poll loop that indexes decoded fields then crashes on its first iteration and reads like a dead endpoint. Parse twice when the decoded value is still a string, and keep the crashed run's transcript as the instrument-error record while re-running only the loop.
## 2026-12-11 — policies that execute their own parse

- A SQL policy that parses then executes the RAW input can be diverged from by any lexer difference between the bundled parser and the server; a policy that returns the parser's REBUILT statement and executes only that makes every accepted statement canonical — parser/server drift then cannot smuggle syntax past the check, because the server only ever sees what the parser understood. When auditing such a chain, confirm at the EXECUTION site which string runs, and check any preview/confirm two-phase flow binds the confirmed write to a digest of the parsed statement (hash comparison) so the input cannot change between approval and execution. Check per-layer reserved-name and column-shape rules too: a policy layer passing a table name the executor's plan layer rejects is correct layering, not a gap.
- A security code that names a protected folder but is generated by shuffling a character string (a non-CSPRNG shuffle) is a hardening note, not a finding, when its effective keyspace is large and the value never leaves the administrator's own configuration — but name the generator in the vendor note anyway: replacing a `str_shuffle`-style sampler with a CSPRNG removes the whole class at no cost.
- An empty CLI lookup that contradicts a just-observed write is an instrument bug until proven otherwise: re-run a dedicated write/read diagnostic and check the query's quoting first — a single-quoted SQL string with an interpolation placeholder interpolates nothing, and the "missing row" was the tool, not the data.
| F-62 | Relative require_once resolved against the probe cwd | A plugin using relative `require_once` paths fatals with "Cannot redeclare class" when a WP-CLI/eval probe runs with cwd inside the plugin source tree - PHP resolves the same file once from the install path and once from the cwd-relative path | Run eval probes from a neutral cwd; treat the redeclare fatal as a harness artifact, never a plugin defect |

## 2026-12-11 — CLI-side REST dispatch

- A CLI probe that dispatches REST requests server-side answers 404 no-route for EVERY route and
EVERY user when the plugin registers its routes on an action the CLI context never fires: clear the
cached server singleton, fire the registration action yourself, and drop trailing slashes from
route keys (registered keys have none, while the registration call does). Two discarded 404-only
matrices are the signature of this; re-run and never record "plugin registers nothing" from a
matrix that skipped these steps.

## Lessons added 2026-12-11 (cycle T108 — sanitized)

- A PoC marker containing double quotes written into block-comment JSON resets the block's
  attributes silently to defaults: a probe then renders normal output and reads like a negative
  result. Use quote-free markers inside block JSON and verify the parsed attributes in the
  rendered context before reading any negative render.
- Loop-style blocks exchange query state through block context and fall back to the global query
  outside a loop: a standalone block render is not the real render path. Reproduce through the
  nested loop/template markup or an archive page where the global query spans multiple pages.
- Core helpers that sprintf label strings (%s without escaping) treat label arguments as
  trusted-by-caller: user-controlled values passed into them are a plugin escaping bug even
  though the raw sink sits in core.

## 2026-12-11 — CLI-side REST dispatch, part 2

- Order matters when warming a fresh REST server in CLI: firing the registration action and
  THEN fetching the server can leave plugin routes unregistered, while clearing the cached
  singleton and letting the server accessor fire the hook itself registers them. If a matrix
  still answers 404 for every role after the singleton fix, debug the route-key filter before
  suspecting the plugin.
- Route keys carry a leading slash: a substring filter anchored at position 0 on the bare
  namespace matches nothing and silently empties the matrix — zero dispatch rows reads like
  "no routes registered". Anchor on "/namespace" or use a plain substring test.
- A REST response object exposes get_status() for success and error results alike; the error
  status accessor exists only on the error class, and a fatal mid-matrix discards every row
  printed before it.
- A default-install surface can be smaller than the route inventory by design: feature-toggled
  controllers register routes only when the feature's settings toggle is on. Read the
  registration conditions before reading an empty matrix as "registers nothing", and matrix
  the enabled state separately as an admin-configured precondition.

## 2026-12-11 — CLI-side REST dispatch, part 3

- `wp eval-file` positional arguments arrive as `$args`, not `$argv` — a script reading `$argv[1]`
  silently runs with an empty value, and a per-case loop then produces twelve identical result
  lines that look like twelve successful variants.
- `array_filter($endpoint['methods'], fn ($m) => in_array($m, $list, true))` is always empty:
  the callback receives the VALUE (`true`), never the method key. Filter on `array_keys()` or
  iterate key/value pairs; a matrix built the first way dispatches zero rows and reads as
  "no methods registered".
- An option that gates plugin-load-time behavior needs a fresh `wp eval-file` PROCESS after the
  write: setting the option and re-registering routes in the same process misses the feature
  bootstraps that ran at load. Two calls, one to persist, one to exercise.
- `is_wp_error()` is a function, not a method — calling it on a WP_REST_Response fatals and the
  fatal kills every result row the run had already produced.
- `var_export(null, true)` is `NULL` (uppercase); parsing it with a lowercase literal silently
  turns an absent-option restore into a bogus value write.
- Fixture role capability drift: a lab role user can carry non-stock capabilities (upload_files on
  an editor). A driven row then passes a gate stock would refuse — record the capability set next
  to the matrix and compare role rows with it in mind before judging a gate.
- WP-CLI eval-file fatals repeat the whole stack trace twice; grep transcripts before storing them
  as evidence, and never read an "empty result" off a transcript still carrying a fatal.

## 2026-12-11 — Debug-module exposure decided by default-state evidence (class-level)
A debug surface shaped as an ungated session flag plus a gated renderer/dump reads as exposure only
when the gate fails open. When the gate is an administrator-set option that ships OFF and the vendor's
own comment names the guest-debug intent, the anonymous probe at default state (option absent, request
refused) decides the class before any debug-on testing: record the default-state evidence first, then
treat the debug-on state as an administrator-configured precondition, not a vulnerability path.

## 2026-12-11 — An unversioned plugin zip download can serve a beta tag (class-level)
`downloads.wordpress.org/plugin/<slug>.zip` (no version) can carry a beta tag while the API's stable
version differs. When a validation claim depends on stable parent behavior, fetch the API's versioned
download_link and verify the parent version with a plugin list before activating; a beta parent can
invalidate gate-order and validation-behaviour conclusions.

## 2026-12-11 — tmpfs /tmp exhaustion reads as a broken install (harness, not target)
WP-CLI extraction goes through /tmp; a near-full tmpfs fails core extraction mid-install with
errno=28 and the site never boots. `df -h /tmp` before a fresh `ctl.sh install`; sweep stale pass
artifacts out of /tmp rather than raising the tmpfs.

## 2026-12-12 — doubled sanitization and by-design unauth handlers (guestbook-class audit)

- A plugin that sanitizes at BOTH the setter and the getter (tag-strip + scalar-field sanitize on write, and again on every display getter) closes the whole stored-XSS class at the write site; when you find a "raw" getter echoed in a template, check whether the getter itself sanitizes before writing a hypothesis row — the echo site is often the sanitized accessor, not a raw property read.
- An antispam chain that marks submissions 'spam' instead of refusing them keeps a full row with the payload: that is a stronger control (nothing renders), but it also means a misfiring harness check silently downgrades every probe to an invisible status — verify the created row's status and read the plugin's own spam log before interpreting "nothing rendered" as sanitization evidence. Honeypot fields with a magic default (a fixed small integer in a second hidden field) are part of the form contract: fetch their values the way the form does, not by guessing timestamps.
- Obfuscated form field names (hash of the site URL) defeat naive HTML parsing, but the plugin resolves them through one helper - ask the server for the same names via its CLI before scripting a form POST, and treat the helper's output as the canonical field map.
- Unauthenticated AJAX handlers that are by-design open (form submit, paginated reads, preview) still deserve a refusal matrix: option-disabled features must answer their disabled message, nonce-gated ones must refuse, reads must return only publish-status rows. A matrix of 15 consistent refusals plus a fully admin-gated remaining surface is an honest cheap close for a medium plugin - no MAP+DIFF worker pair needed.
- A cross-status duplicate check (dedup comparing a new submission against rows in EVERY status, including spam) is worth noting as design: it lets one invisible spam row block a visible resubmission, and it is also the reason a stale fixture can masquerade as a broken endpoint.

## 2026-12-12 — option-gated registration hides a live surface from a default-install probe (class-level)

- An integration plugin can evaluate registration gates at load time against two stored options (a connected-account key and a feature opt-in): with both unset, NO visitor-facing handler or route registers and admin-ajax answers the generic refusal for every plugin action. A "no unauthenticated surface" conclusion drawn on a fresh install is then a claim about the DEFAULT state, not about a production store where the plugin is connected and enabled. Configure the gates (lab-side dummy values) and re-check has_action before ranking the surface — and record both states separately.
- A machine-to-machine gate with a fallback branch that checks a secondary credential for PRESENCE but never compares its VALUE lets anonymous callers reach the fallback topic. Harmless when the only fallback topic discloses public information, but the pattern generalizes: enumerate every gate branch, and test each branch's credential check independently — one live 200 through a fallback branch is how the branch list gets verified, not how a finding is claimed.
- Admin-download endpoints added after a vendor security sweep can still be honest: capability check placed BEFORE the referer/nonce check, and streamed bundles built in a temp file deleted after streaming never land under the web root. Prefer reading those handlers before spending a lab cycle on artifact-exposure hypotheses about them.

## 2026-12-12 — a vendor license-client AJAX registration is a pointer until the object is constructed (class-level)

- License/telemetry SDKs often register their AJAX actions inside a constructor that only runs lazily (client->license() style accessors). A gated-looking (or ungated-looking) registration found by grep may never fire if the plugin never touches the accessor — confirm with a tree-wide grep for the accessor call before spending a hypothesis row on it, and record the dead registration as a design note, not a gate gap.
- The same laziness hides surface: an endpoint that DOES fire exists only after some admin UI path first constructs the object. For both directions, resolve construction sites before judging the AJAX surface of a bundled SDK.
- An option printed into front-end markup is disclosure-by-design only when the plugin's own shipped client code already sends that value to the vendor in every browser session (a public SDK client id); establish that fact from the shipped script, not from the setting's name, before rejecting the exposure row.
## 2026-12-12 — a form whitelist is not a server-side whitelist (class-level)

- A settings framework that registers one sanitize wrapper for the whole option array applies per-field callbacks only where a field declares one: a select or radio field's option list lives in the rendered HTML alone, and the registered setting accepts any string the form never offered. Treat every whitelisted-by-UI value as unvalidated input and rate a downstream injection by the writer tier, never by the widget type.
- The disposition follows the writer: when the only save path is the core options handler behind the manage_options tier — no REST exposure, no import writer, no AJAX alternative — a raw echo of that value is an administrator-tier vendor note, not a finding. Enumerate the OTHER save paths (REST show_in_rest, import/export, option writes from other features) before concluding the tier.
- The writer-tier conclusion is a claim about the save paths, so an inventory that stops at the settings page can miss an equal-tier or lower-tier writer; cross-check the option name across the whole tree (REST field registration, importers, CLI commands) before recording the tier.

## Appended 2026-12-12
- An advisory-database slug page can answer with a soft redirect (302 to the vulnerabilities
  listing) while the page BODY renders the not-found state; canonical URLs and social-preview
  metadata are built from the requested URL and prove nothing about whether the plugin exists
  in the database. Read the body text before recording "in the database" or "never in the
  database" — the HTTP status alone misclassifies both ways.
- A results/probe table pasted into a hypotheses ledger file is ingested by the register
  builder as hypothesis rows and lands as UNCLASSIFIED open rows that then haunt the
  unresolved-hypotheses index. Evidence transcripts belong in an evidence/ file; the ledger
  carries only decided rows, each with its own validity line.
- Unrestricted data-* kses whitelists store markup that only the plugin's own JavaScript executes.
  A `wp_kses_allowed_html` filter that adds `data-src => true` (unrestricted values) lets a low-tier
  author save `data-src="javascript:..."` - no bad-protocol check applies to unrestricted attributes.
  Before ranking it, read the plugin's JS sink: assigning the attribute to `img`/`video`/`source`
  `src`/`srcset` is inert in every modern browser (javascript: URLs do not execute there), and frame
  or embed elements are usually stripped at save. It becomes a finding only when the sink element is a
  navigation/frame context the save path permits, or when a lower tier can store what a higher tier's
  markup readers will execute. Always pair the kses whitelist read with a dynamic save as the real
  role, never as the CLI user.

## L-XXX (2026-12-12, class-level) - registration-time route gates make every non-admin REST answer 404, not 403
A router that computes the caller's role BEFORE register_rest_route (skipping registration entirely for non-admins) leaves a signature in dynamic results: anonymous and low-role probes return `rest_no_route` 404 instead of the usual 401/403, and a per-role matrix run through WP-CLI shows 404 in every column including the privileged one - because a CLI dispatch never satisfies the request-shape check the router uses to decide it is on a REST request at all, so the router object is never constructed. Read that uniform-404 column as an instrument artifact, never as "blocked for admins too": prove privileged liveness with one authenticated HTTP request (cookie login, REST nonce scraped from a read-level admin page), and note that route namespaces can also differ in METHOD (a POST-only router 404s a GET even for the admin, which reads like a gate failure when it is a method mismatch).

## L-YYY (2026-12-12, class-level) - a plugin whose telemetry grep is empty needs no egress mitigation, and the absence is a claim to bound
The standing rule mitigates egress before activating a plugin with vendor telemetry, but "telemetry" is bounded by the primitives you grepped. `curl_init`, `wp_remote_*`, `fsockopen` cover the usual channels; a plugin that ships a shared "dashboard" library can still be clean if the grep list also covers `file_get_contents` on URL-ish arguments and `wp_safe_remote*`. Record the exact grep list with the claim, so a later pass extending the list can tell an honest negative from an untested one; absence of outbound code in the shipped archive says nothing about vendor-served feature modules (the bootstrap-plugin trap), which the archive size and feature count should also rule out before the negative is recorded.

## 2026-12-12 — a shared tool framework does not inherit a sibling's per-tool capability gate (class-level)

- Vendors that ship several plugins over one shared admin/tool library implement each plugin's tool dispatcher separately even when the transport, the tool naming and the library are shared. One sibling gated its destructive tools with an execution-time capability check; a sibling of the same vendor dispatched tools of the same classes (delete/trash/recover) with NO per-tool capability check at all, relying on the transport's configured secret alone. Read every sibling's dispatcher for its own gate; do not carry a clean sibling verdict across the lineage. Eligibility note: when reachability requires an administrator-configured precondition (optional integration active plus opt-in option plus admin-set client secret), the gap is a hardening/vendor note, not a findings-track item.

## 2026-12-12 — a deletion surface guarded by scan-state, not only by capability (class-level)

- A media/file cleanup plugin's destructive endpoint can be double-gated: capability at the router AND a completed-scan requirement inside the operation itself (refused unless the item was already set aside on purpose). When mapping such a plugin, record BOTH gates; a capability check alone in the inventory understates the guard, and a scan-state guard keyed on an internal analysis version can also strand legitimate deletions after an upgrade (fail-closed functional defect, not a hole).

### 2026-12-12 - a render callback only sees schema-conformed block attributes (class-level)

- A Gutenberg block's server-side render callback does not receive the raw attribute JSON a
  post carries: values are coerced or validated against the block's declared schema (attribute
  types in block.json plus the core supports enums) before the callback is called. An unescaped
  interpolation in the callback can therefore be UNREACHABLE through the declared schema, and
  the callback's missing escaping alone is not a finding. Rank it only after logging the
  attributes the callback actually receives (a render_block filter on the lab install); a
  negative render with crafted quote-bearing JSON is more often this control than a sanitiser.
- Harness notes from the same investigation: calling a render callback from WP-CLI is often
  EMPTY because there is no main query (the get_post() call returns null and the callback takes
  an early empty return) - that run is an artifact, not a sanitiser result. And a
  serialize_blocks round trip re-encodes quotes as unicode escapes while keeping the JSON
  parseable, so quote-bearing attributes survive the the_content round trip; parse-failure
  assumptions about such attributes are wrong at render time.

### 2026-12-12 - block ref attributes feed content walkers without status or permission filters (class-level)

- Any server-side walker that resolves a post object from a block attribute (the reusable-block
  ref pattern: a numeric ID carried in the post's own block JSON) receives attacker-malleable
  input. If the walker collects text from the resolved object and renders it in the embedding
  page, a published post can surface another post's headings/titles regardless of that post's
  status, with no read-permission check anywhere in the chain. Audit every get_post()/walker
  call keyed on a block attribute; the fix is a status check or a read-permission check at the
  resolution site. Eligibility note: the leak is usually unpublished titles/heading text only -
  the held low-impact class - but the pattern applies to any walker that renders resolved
  object content.
### 2026-12-12 - a slug-named activation check can disagree with the plugin list when the main file name differs (class-level)

- A plugin archive whose main file carries a different filename than the slug installs and activates fine, but an is_plugin_active check built from the slug-named path answers INACTIVE while the plugin list says active - a false negative that reads like a failed activation. Resolve the real main file from the active_plugins option or the archive header file before recording plugin state, and when the list and the eval disagree, suspect the path you typed, not the install.

### 2026-12-12 - an interpolated AJAX registration is invisible to a vendor-excluding literal grep (class-level)

- An AJAX registration built by string interpolation inside a vendored library is invisible to a literal grep that excludes vendor directories - a plugin can have exactly one registration site and it can live entirely in the vendor copy. The census UNPARSED line is the pointer: read interpolated registration sites by hand, and when a vendor ships two namespaced copies of the same library, diff them; namespace-only differences are expected, anything else is a real divergence.
### 2026-12-12 - a handler registered only inside an admin-context branch is invisible to CLI probes (class-level)

- An AJAX handler whose registration sits behind an admin-context conditional fires for real admin-ajax
  requests but never registers under a CLI process, so a CLI dispatch is a silent no-op: no hook, no die,
  no output - which reads like a refusal or a dead endpoint. Read the registration chain (constructor ->
  initializer -> context branch) before any CLI-based dynamic test of a handler; test context-gated
  handlers over live HTTP with a real session, or record the CLI result as an instrument artifact, never
  as evidence of a gate.

### 2026-12-12 - an output-buffer capture dies with the handler (class-level)

- A probe that wraps a dispatch in an output-buffer capture loses the response when the handler ends in
  the framework's JSON-and-exit helper, because the exit runs before the capture is read: the probe then
  prints nothing and the emptiness reads like a silent refusal. Print markers to plain stdout around the
  dispatch, or let the JSON reach stdout unbuffered, so a mid-handler process exit is distinguishable
  from an empty handler body.

### 2026-12-12 - the hypothesis index parses table rows only (class-level)

- A program register that builds its hypothesis index from markdown table rows silently records zero
  rows for a ledger written as prose bullets: the closure looks complete while the index carries nothing,
  and the row count staying flat after a closure is the only visible signal. Write every ledger in the
  row format the builder expects, and after closing a target verify its slug has rows in the generated
  index before declaring the closure recorded.
- A post type registered public with show_in_rest rides CORE's REST router, not the plugin's: per-route permission classes the plugin wrote for its own namespace never see requests on /wp/v2/<type>. Any postmeta it registers show_in_rest with only a write-side auth_callback is then readable by whoever core deems able to read the post - for a public type with published posts, that is everyone. Read side and write side of register_meta are separate decisions; the auth_callback argument gates only writes.
- A vulnerability advisory fixed by restricting one read path can leave the sibling surface untouched: after a vendor closes the authenticated route that exposes an object, audit every OTHER route that serializes the same object - core REST routes created by post-type registration are the ones the fix never touches.
- `publicly_queryable => false` removes front-end query vars, not REST reachability: the REST route is created by show_in_rest, and core's single-item read check keys on the public flag and post status. Treat the two flags as independent when estimating anonymous read exposure.

## Update 2026-12-13 (T128, worker-grade)

- Status-cell lesson reinforced from F-79 in practice: the rewritten wpzoom-portfolio ledger keeps every
  Validity cell as a bare vocabulary token in the template's column 10; prose cells around it carry the detail.
- Family-signature yield, generalised: when a reproduced signature (public CPT + show_in_rest metas) reproduces
  again in a sibling, check the object's default significance BEFORE celebrating — attachment URLs and layout
  markup reproduce the exposure but not the eligibility; record the sibling closure separately from the seed
  finding so the lane's real yield stays visible.
- Shortcode render-block pattern: any code path that runs get_post(id) -> parse_blocks -> render_block without a
  status/cap check turns ID-known unpublished content into anonymous full-content disclosure; the null-id case
  (PHP 8 warning, not a fatal) is NOT an availability finding when display_errors is off.
- register_post_type public=false with show_in_rest=true is a public read route for collection and single items
  (check_is_post_type_allowed passes on show_in_rest alone) — inventory tools that key on `public` alone miss it.
## Added 2026-12-13

- A harness that dies before its first verdict line is a void run: exit 1 with only a traceback reads like a completed clean sweep, and recording "no flags" from it is an invented negative. Require at least one emitted verdict marker before trusting any instrument output, fall back to the manual per-handler census, and disclose the crash in the closing record as the reason the manual result stands in.

- An OAuth dynamic-client-registration surface with an opt-in approval toggle is not a defect by itself: the consent screen, PKCE and redirect binding are the designed controls, and a victim clicking Approve on the designed screen is a social-engineering class, not a code flaw. Record the default-off approval toggle as a hardening note instead of a hypothesis hit.
## Added 2026-12-13 (second batch, worker-grade)

- A fresh-install failure that blames the plugin can be disk exhaustion: a shared small tmpfill of scratch
  from earlier passes leaves the core archive plus its extracted tree without headroom, and the extraction
  dies mid-copy while the archive itself passes every integrity check. Check scratch-filesystem space and
  prune stale artifacts before any core download or install, and set the diagnostic order to capacity first,
  archive integrity second - a partial tree is a capacity signal, not a broken package.

- A census counts registrations, not surfaces: hook registrations that live in a class which is never
  required and never initialised do not exist at runtime, and the defects inside them (a gate-less form
  handler, an inverted nonce predicate in front of an attacker-controlled file-read argument) are latent
  code, not attack surface. Trace the loading chain before dynamic testing, and confirm any dead-code
  conclusion with a live refusal at the actor tier plus a database or filesystem absence check - reading
  alone is not the control.
## F-81 extension (2026-12-13, class-level) - a second death mode before any verdict
The invariants harness died differently this time: a PHP parse error inside its own embedded snippet on a newer PHP parser, again before any verdict line. The rule stands: a run with zero emitted verdict markers is a VOID RUN whatever the traceback says; fall back to the manual census and record the harness death honestly.

## F-84 (2026-12-13, class-level) - a blanket route gate can hide the per-object filter that closes the class
A route whose permission callback is a coarse capability next to a handler that maps arbitrary object IDs reads like an IDOR lead. Before spending a dynamic test, read the write function itself: if every incoming ID is filtered through the meta-capability check inside the creation routine, with the refused count returned to the caller, the route-level blanket gate is not the only gate and the lead dies at the statement read. Corollary: a write route gated by a view-named permission is style, not a boundary break, when the write path carries its own per-ID filter.

## F-85 (2026-12-13, class-level) - a shipped archive can be missing the assets its own gate depends on
A plugin's admin screens returned 500s because the distributed archive lacked the compiled asset manifest its enqueue code requires - and that same function was the only place the plugin issued the session token its AJAX handlers check, so the entire handler surface refused every actor. Two general rules: (1) before ranking in-handler capability checks as the effective gate, verify the shipped archive can actually render the page that issues the token - a broken UI can silently close a security surface, and a functional defect found this way is recorded as a functional note, never as a vulnerability; (2) a handler whose checks sit inside an input-isset branch answers with the handler's own error message before any gate when the input is absent - read what an empty-input request returns before recording an action as refused in a census.

## F-87 (2026-12-13, class-level) - status-cell heuristic hijack
A ledger row classified UNCLASSIFIED although its validity cell was clean - the status-cell heuristic scans cells in order and picks the first short cell starting with a status word; a supporting-evidence cell beginning with a common verdict-shaped word won over the real status cell. Fix: read status_raw for the misclassified row, reword the hijacking cell so it neither starts with a status word nor is short enough to match, then re-verify row count and per-row states.

## F-88 (2026-12-13, class-level) - eval-file argv
A lab fixture passed arguments via argv and silently operated on ID 0 - negative results read like "post not found" and a control seemed to fail. wp eval-file exposes arguments as the $args array, not $argv; probe the plumbing with one echo of the received argument before trusting any negative result.

## F-89 (2026-12-13, class-level) - a Validity cell longer than 140 characters is invisible to the status picker
A ledger row stayed UNCLASSIFIED although its Validity cell began with a clean status word: the
status-cell picker skips any cell over 140 characters (its length guard), then falls back to the
first cell anywhere in the row that is 60 characters or shorter - which can be an
attacker-prerequisites, impact or eligibility cell with no status meaning. After every closure,
re-read the UNCLASSIFIED count AND the per-row status_raw of new rows; keep the validity cell
under 140 characters and move qualifiers into the lesson column.

## F-90 (2026-12-13, class-level) - an abilities-API fixture must register inside the registration hook
A lab fixture registered its throwaway test abilities at plugin-load time and the registry stayed
empty: wp_register_ability only takes effect during the wp_abilities_api_init hook, so every probe
against the fixture read like a clean refusal and the negative results were produced by abilities
that never existed. Register fixture abilities from a mu-plugin hooked on wp_abilities_api_init,
and confirm the registry contents with a live census before trusting any refusal matrix, exposure
list or role matrix built against them.

### 2026-12-13 — F-91 (ability-registering-plugin pass)
- Two callback classes sharing a method name make the guard-order census resolve the wrong
  defining file; the "NO GATE" flag then points at code that is not the hook's handler. Read
  the registration site, identify the bound instance, read that handler.
- In the Abilities API REST run route, input validation runs BEFORE the permission callback:
  a 400 "invalid input" response proves nothing about the gate. Feed the run route a valid
  typed input (an actual array for GET, JSON body for POST) before reading the refusal code.
- `mcp.public => true` in ability meta advertises the ability over MCP transports but does
  not relax its permission callback - confirmed fail-closed live in a second plugin.

## 2026-12-17 (pw-woocommerce-gift-cards): nonce-mint-site census
- For nonce-only admin AJAX handlers, the gate question is not "is there a capability check"
  but "who can mint the nonce". Enumerate every wp_create_nonce site for each action name
  before ranking: when all mint sites live on pages a low role cannot load, the missing
  capability check is defense-in-depth, not a vulnerability - record a hardening note keyed
  to the mint sites (any future localization of those nonces into a lower-privilege page
  opens the whole surface). Pair with the anonymous dynamic refusal as the second half of
  the evidence.

## 2026-12-17 (wpb-popup-for-contact-form-7, class-level)
- A nonce check commented out "for caching" (a vendor-removed gate) usually signals a
  deliberately unauthenticated endpoint, not a missing check: audit what survives between
  the request and the side effect instead of reporting the absent nonce. When the surviving
  path only renders a public-by-design object (form markup), the surface is disclosure-class
  and closes at triage without a lab install.
- A nonce minted to every visitor (wp_localize_script on a front-end-everyone enqueue)
  cannot gate anything against any visitor - treat all checks built on it as decorative
  and grade the boundary by the handler's own checks.

## 2026-12-17 (compressx, class-level)
- A central AJAX guard whose per-handler role parameter is only forwarded to a filter
  makes every named per-feature role decorative: the effective gate is the guard's
  default check (manage_options), so per-feature role keys may never be read as
  narrower authorization. Read the guard's default branch first; a feature-key gate
  exists only where an installed filter consumes the key. This shape fails closed -
  the inverse (a filter-widened default, or role keys checked without a default
  administrator branch) is where role-widening defects hide.
- An entry-point coverage script must tolerate every registration shape before its
  "0 ungated handlers" is trusted: array( $this, ... ), [ $this, ... ],
  [ __CLASS__, ... ], and trailing priority/args (add_action(..., callback, 20)).
  One missed shape hid the only ungated handler on the first pass; the cross-check
  that caught it was the census count (76) against the script count (72).

- A nonce check whose failure branch only prints an error and falls through (no
  return/exit after the check) is decoration, not a gate: the handler stays fully
  reachable without any nonce. The dangerous pairing is a fall-through check with
  handler logic built from request data (status lists, post types, search terms) -
  the fallback then becomes privilege-tier enumeration with no credential at all.
  Read what the failure branch DOES, not just whether a check exists at the top.

## 2026-12-17 (lab-environment, class-level)
- A sandbox /tmp on a small tmpfs (512 MiB) accumulates pass debris (old target archives,
  discovery JSONs, extracted trees) until wp-cli's core extraction fails with errno=28
  "No space left on device" while the real disk still has gigabytes free. The truncated
  install (core tree stops at a few hundred fewer files than expected) reads like a broken
  archive or lab. Before any install, and at cycle start, sweep /tmp of scratch from earlier
  passes; diagnose errno=28 by checking tmpfs usage first, not the disk.
- A plugin metadata API response can omit a field (e.g. the active-install count) without any
  request flag causing it. A prior pass's value is a claim, not a measurement: carry it in the
  record labelled as prior-value and re-verify before any write-up that depends on the number.

## Client-side DOM-copy sinks (2026-12-17, class-level)
- A client-side library that copies an ALREADY-RENDERED DOM node into new markup (a lightbox
  overlay, a preview pane) adds no capability: the node is live in the same document, same origin,
  and its content is governed by the write site (save-time filtering), not by the copy. Before
  calling an `innerHTML = node.innerHTML` shape a stored-XSS sink, ask what could be inert in place
  yet active on copy within one document — for save-time-filtered content the answer is almost
  always nothing; record the sink as hardening context, not a finding.
- A plugin whose only extension points are developer-side `apply_filters` calls with hardcoded
  defaults has no user-reachable input path even when those values are interpolated unescaped into
  inline JavaScript; record it as a lineage watch-item (the injection path would live in whichever
  OTHER plugin wires request data into the filter), never as a finding against the target itself.

## Nonce-mint-site census (2026-12-17, class-level)
- A privileged AJAX handler gated by a nonce but with no capability check is only as strong as
  the set of screens that MINT that nonce. Before ranking it Subscriber-reachable, enumerate
  every wp_create_nonce call site for the action string and read who can load each screen: a
  nonce minted only inside a metabox on a custom-post-type edit screen whose capability map
  requires an editor-level cap is editor-reachable by construction, and the handler needs no
  separate capability line to stay gated. Record the reasoning (mint sites + who reaches them),
  not just the missing capability check, and rank the residual exposure accordingly - an
  ungated nonce-protected upload is a depth-of-defense note, not an actor upgrade.

## Display filter vs enforcement layer + fixture validity (2026-12-17, class-level)

- A list that hides restricted objects is a display filter, not an enforcement layer: test the
  object's apply/use path separately, and prove the boundary in BOTH directions in the same
  visitor session — the restricted object refused while the condition is unmet, and the SAME
  object accepted once the condition is genuinely met. A control that only ever refuses cannot
  distinguish "restriction enforced" from "endpoint broken"; one that only ever succeeds cannot
  distinguish enforcement from a blanket block.
- Before reading any refusal as the plugin's enforcement, verify the fixture itself is valid:
  a product without a price is not purchasable, a coupon without a status is dead — the harness
  then reproduces the correct refusal for the wrong reason. Server-side ground truth for the
  fixture (purchasable, publish status) precedes every dynamic verdict.
- A front-end nonce extraction regex that assumes flat JSON breaks on nested braces
  (wp_localize_script objects nest): parse the whole var block, then read the nonce field. An
  empty nonce reads as "-1" — identical to a tampered-nonce refusal — and silently turns the
  battery into a no-op run; discard the whole run, fix the instrument, re-run.
- A 'drag and drop builder API' in a plugin description can resolve to a nonce-gated save_post metabox chain rather than a reachable AJAX surface: before spending a lab cycle, resolve who can mint the nonce - the CPT's capability_type decides the writer tier, and a nonce that exists only on an Editor-tier edit screen needs no capability check inside the save handler.
## 2026-12-17 (T214, class-level)
- A vendor site can start 302-redirecting a known database page to a plain-http URL; a fetch
  wrapper pinned to https by policy refuses the redirect and the failure reads as a lookup
  refusal or a site block. Read the redirect target first, then fetch the destination directly
  over https and re-run the control on the NEW page format before trusting any 404 verdict.
- A register/ledger builder that picks the "status" cell by scanning columns left-to-right can
  grade the validation-plan or prerequisites cell instead of the verdict: a plan cell beginning
  with a status word ("Closed statically...", bare "None") wins, and a verdict cell longer than
  the builder's per-cell cap is skipped, so a REJECTED row can be recorded REPRODUCED. Diff the
  per-row (id, state) list after every ledger edit, keep verdict cells under the cap, start the
  other cells with non-status words, and never leave a bare "None" in a scanned column.
## 2026-12-17 (T215, class-level)
- An unescaped concatenation of author-controlled values into a block renderer's class/style
  attributes is not automatically injectable: the core wrapper-attributes helper esc_attr's
  every merged value and filters style values through the safe-CSS list before output. Verify
  the escape chain at the OUTPUT helper, not at the plugin source, before writing the
  hypothesis - and confirm the kill by rendering both a low-role-stored and an admin-stored
  payload and reading the actual attribute bytes.
- A save-path control that rewrites raw quotes inside block-comment attribute JSON to unicode
  escapes does NOT stop the payload (the escapes decode back at parse); the harness trap is the
  fixture: passing unslashed content to the post-insertion call silently strips backslash
  escapes and masquerades as "the payload was stripped on save". Slash the fixture content,
  discard the wrong run's conclusion, and re-run from scratch.

## Update 2026-12-18 (T216 cycle)

- A handler that reads only the POST superglobal answers a GET-shaped probe with HTTP 200 and an
  empty body while the registration is live and the handler ran; an empty 200 is NOT evidence the
  handler is dead or unregistered. Send the request in the shape the code reads before concluding
  anything about reachability.
- A redirect-following login client can complete the login (302 plus auth cookies issued) yet carry
  no valid session on the next request, so every "authenticated" row it produces is actually the
  anonymous result. Verify authenticated state on a control endpoint that only works logged in
  before recording any role matrix from such a client; prefer a two-step cookie-jar client that
  takes the session cookie, posts credentials once, and never follows the redirect.
- An activation step whose success line is read from a truncated log can be silently failed (an
  argument error swallowed by the same capture); confirm active state with the runtime check
  (is_plugin_active eval) before any dynamic conclusion drawn from an endpoint that answers the
  anonymous and authenticated worlds identically.
## Update 2026-12-18 (T217 cycle, class-level)

- A site-wide guard hooked at a single request-lifecycle action is not site-wide. In WordPress,
  `parse_request` does not fire for direct PHP entry points (admin-ajax.php, xmlrpc.php,
  wp-cron.php), and the REST API dispatches through the SAME action via a core callback that is
  registered before any plugin code loads - so at equal priority the API answers before the guard
  runs. When a product's whole function is "hide/lock X", test X against every entry-point class
  with canary content, not just the front door; gate each surface at its own authentication layer
  (for REST, the `rest_authentication_errors` filter). A regression test for such a guard is a
  matrix (front-end, REST rewrite and `?rest_route=` shapes, XML-RPC, admin-ajax), never a single
  front-end request.
- Measure what is actually exposed before ranking a gate bypass. Core's own authorization gates
  usually still hold behind the bypassed layer: drafts answer 401, pending comments stay unlisted,
  settings and user listings stay forbidden. If the only objects served were public anyway once
  the window ends, the defect is real but its impact is a timing/integrity gap, and several
  programs will classify it as general information disclosure - write that rejection vector down
  at triage instead of discovering it in triage feedback.
- Page caches bypass ANY PHP-layer guard: a "hidden" page can sit in a page cache from before the
  guard was activated. Purge-on-state-change (as some plugins do on activation) narrows but does
  not close this; note it as a residual in any guard analysis.
- An activation hook that demands a plugins-screen nonce breaks every nonce-less activation path
  (WP-CLI, core REST plugin activation, some bulk flows). This fails closed - a functional defect,
  never report it as a vulnerability; work around it in the lab by toggling `active_plugins`
  directly and disclose the workaround in the harness notes.

## Update 2026-12-18 (T218 cycle, class-level)
- A gate that ANSWERS with a redirect but does not TERMINATE is fail-open: on admin-post hooks,
  `wp_safe_redirect()` sends a Location header and execution continues to the side effect below.
  A bare `return` is safe inside an AJAX callback (it ends the handler) but a redirect is not an
  exit — read the statements AFTER every gate line, and treat each redirect-without-exit as an
  unguarded write until traced. The same shape defeats nonces: a failed nonce check that only
  redirects leaves the write reachable, which also turns the endpoint CSRF-able against admins.
- Before spending a lab cycle, trace EVERY output echo of every value the suspected write reaches:
  when the whole downstream render is escaped, an access-control lead collapses to integrity-only
  and dies at the eligibility gate instead of costing a reproduction. The census that finds the
  lead and the escape trace that kills it are both one file read each — do the second first.

## Update 2026-12-18 (T219 cycle, class-level)
- An AJAX bundle carrying a silent-plugin-upgrader copy reads high-value at first sight (arbitrary
  package to download_url, activate_plugins from a POST field); the census kills it in one read:
  nonce-FIRST registration + install_plugins/activate_plugins + file-mod-allowed makes the whole
  bundle administrator-equivalent. Run the census before spending any thought on the sink.
- A front-end redirect hook on init is a pointer to the rule engine, not a reachable sink: when the
  redirect TARGET is admin-configured and every request-supplied candidate passes
  wp_validate_redirect, the actor below administrator cannot move it. The one raw path in the same
  class sat behind a default-off administrator setting - the precondition clause closes it before a
  lab cycle.
- Verify the ACTUAL constant-derived table name (not the plausible slug) before reading an empty
  query as "activation failed": a wrong LIKE pattern in SHOW TABLES reads exactly like a missing
  table. One wp eval of the constant settles it.
- WP-CLI 3.x user rows can carry roles as a string or null; a role-simulation loop that
  implode()s roles must tolerate both or it dies mid-loop after printing the rows that matter -
  the error is the loop's, not the plugin's, and the printed rows still stand.

## Update 2026-12-18 (T220 cycle)

- A core hook signature recalled from memory is a hypothesis, not evidence: the generic
  `edited_terms` hook was remembered as passing the taxonomy and would have produced a false
  functional-defect note (a handler reading `$term_id` from it). The installed core's
  `do_action` line plus one live dispatch settled it (term_id-first). Verify every hook
  signature from the installed core source before writing a defect claim.
- A GraphQL extension whose entire surface is field registration over public data (zero
  update_option/meta/file/unserialize sinks anywhere in the tree) offers only a disclosure-class
  surface: the write-sink grep at triage closes it without a lab install. One 10k-install
  candidate died in minutes this way; the download + grep cost less than a map worker.
- This WP-CLI build rejects `--skip-update-check` on several subcommands (unknown parameter):
  when a determinism MU-plugin already blocks update pings, drop the flag instead of hunting
  per-command support; a parameter error aborts the whole script mid-sequence.

## Update 2026-12-18 (T221 cycle, class-level)

**Self-minted nonces are not a gate — test the capability layer with the nonce PASSES.**
When an AJAX handler's nonce action is a fixed string known from source, any logged-in user
can mint a VALID nonce for it in WP-CLI (`wp_set_current_user(low_role); wp_create_nonce(action)`).
That converts the test from "does the nonce refuse" (it always does for a forged token) into
"does the capability gate catch the request with a VALID nonce" — the strongest dynamic shape
for the write tier, because it exercises the actual gate that stands between a Subscriber and
the side effect. Pair it with a before/after read of the exact option or meta row the handler
would write; a refusal JSON plus an unchanged store is the full evidence pair. Harness note:
handlers that read `$_POST` directly need `$_POST` populated too — a test script that fills
only `$_REQUEST` silently starves every handler whose first `$_POST` read precedes its gate,
and the resulting early exit reads like a gate verdict when it is actually a missing-argument
failure. Fill both superglobals, and read the refusal's own message ("Invalid order." vs
"Permission denied.") to know which check fired.

**A vendor's own security sweep closes the tier it touched — rank the untouched siblings up.**
This target's advisory history (three reflected-XSS advisories fixed in one 4.3.10 release)
predicted exactly what was found: the option-write tier every advisory pointed at is uniformly
nonce+capability gated with strict key allowlists, while residual weaknesses cluster in code
the sweep never had a reason to visit — an unescaped render of an administrator-authored
option, an unvalidated post-id in a high-priv handler, and a configuration-toggle delta on a
mirrored core flow. When the changelog or advisory list names the swept class, read the
handlers of that class FIRST as likely-closed, and spend the budget on registered-but-unswept
surfaces (front-end mirrors of core flows, order/meta writers, render paths of stored values).

## 2026-12-18 additions (T222 pass, class-level)

| F | Lesson |
|---|---|
| F-99 | A metabox-minted AJAX nonce lowers the actor bar to ANY role that can load the editor page for that post type, even when the handler acts on arbitrary objects: `wp_nonce_field` in a `capability_type => 'post'` editor page is mintable by a Contributor (own draft), so a nonce-only AJAX handler that writes by request-supplied IDs/keys is Contributor-reachable despite looking admin-flavored. Before ranking a nonce-gated handler, find WHERE the nonce is minted and who can load that page — not merely whether the check exists. |
| F-100 | The nonce FIELD name is the custom field name (`edit-<field>-nonce`), not the action name — scraping a minted nonce by guessing `edit-rating-nonce` from the AJAX verification parameter failed once (0 occurrences, request ran with the literal string, control and attack both read as refusals). Read the `wp_nonce_field( $action, $name )` call and build the field id from `$name`; a NOT-FOUND scrape must abort the attack, never send the marker string. |
| F-101 | An int-coercion rewrite placed BEFORE an if/else (`if ($rating == 0) { $rating = 5; } if ($rating) update else delete`) makes the delete branch dead code: record it — a hypothesis that lists "write or delete" overclaims by one half. |
| F-102 | On api.wordpress.org, adding ANY `request[...]` subkey beyond the minimum (including `request[per_page]`) switches query_plugins responses to a filtered field set with `active_installs` absent; plain slug-only `plugin_information` responses ALSO omit `active_installs`. The reliable shape is `plugin_information` with `request[fields][active_installs]=1` — which returns installs plus a small field set (fine for decision-time rechecks; fetch changelog separately when needed). An install-band filter silently keeping zero rows from a parsed 200 response is this trap, not a thin market. |
| F-103 | An ownership gate that compares a request-supplied object identifier against the SAME identifier echoed back from a client-side store (cookie, local storage) is not an authorization check when that store is unsigned and unauthenticated: possession of the identifier alone satisfies it. Real ownership needs a second, row-bound secret issued only to the legitimate client and compared constant-time. Audit a vendor fix for this shape by reading not only the new gate but the storage layer beneath it: token/row ADOPTION paths that reuse an existing server-side key from request data can migrate an authorized-looking write into another actor's row, silently re-opening the class the fix closed. |

## 2026-12-18 additions (T224 pass, class-level)

| F | Lesson |
|---|---|
| F-104 | A handler's registered AJAX action does not fix the channel its gate reads: when the callback reads `$_GET`, a probe that sends parameters in a POST body never reaches the nonce or capability check — admin-ajax answers a bare `0` and the run records as a refusal that never touched plugin code. Match the probe channel to the superglobal the callback actually reads before recording any gate result, and treat a bare `0` on a wp_ajax_ handler as "may not have entered the handler" until the channel is confirmed. |
| F-105 | A verified remote push does not update the local working copies: a pass can stage its repository additions, push, read-back verify — and still leave the local files at the previous content, so the next pass builds "new" rows on a stale base and duplicates content. Before any repository append, hash the local file against the branch tip's raw.githubusercontent SHA-256; when they differ, the remote wins and the local copy is replaced from it before editing. |

## 2026-12-18 additions (T225 pass, class-level)

| F | Lesson |
|---|---|
| F-106 | When a plugin's wp.org changelog section (and readme) is only a link to the vendor's own site, the sweep signal is not unreadable — it is in the diff: download the last advisory-fixed version tag and the current one from wordpress.org and diff them. Sanitizer functions introduced at save paths, SELECTs narrowed to the columns a renderer reads, and capability filters threaded into new APIs are the vendor sweep's fingerprint and extend the effective cooling window past what the advisory dates alone suggest; the diff also points the sibling-sink hunt at exactly the files the sweep touched. |
| F-107 | A credential of (sequential row id + the row's own email) looks like an authorization boundary but is a design choice with a fixed reach: before ranking it, enumerate what a holder can actually DO — if every write credits the row's owner, reads return counts only, and no delete/alter path exists, the reach is integrity-only and the id+email validity oracle is an excluded status-flag class. Confirm the reach empirically (mint the token, run the write, diff the rows) so the disproof is evidence, not an argument. |

## 2026-12-18 additions (T226 pass, class-level)

| F | Lesson |
|---|---|
| F-108 | A wp_mail capture harness that short-circuits delivery must still model recipient validity: returning unconditional success for an empty recipient made the default-config state read as 'enquiry sent successfully' when a real stack refuses the empty address and the plugin shows its failure message. Filter captured calls on recipient plausibility and return the real failure for invalid ones; also expect plugins to call wp_mail with an EMPTY recipient on unset settings (explode on null yields array('')) - that call is the default-state evidence, not noise. |
| F-109 | A plugin's front-end form can be gated not by a setting but by a GLOBAL variable that only its own other hook sets (a footer-rendered template checking the flag that the button renderer sets on a classic-theme hook): on block themes the form never renders, which is a configuration state, not a missing surface. When a rendered fixture must be exercised, a test-only shim that replicates the plugin's own global-set is legitimate harness work - record it as a harness detail and never as a plugin defect. |

## 2026-12-18 additions (T227 pass, class-level)

| F | Lesson |
|---|---|
| F-110 | An SQL string-interpolation in a query FILTER is actor-bound to the context where the filter actually fires: resolve the hook's construction site (which admin page, which REST namespace, whose permission callback) before ranking - a missing prepare() reachable only through reports/Analytics pages gated by view_woocommerce_reports or manage_woocommerce is an administrator-only defect (hardening note), not a bounty-class SQLi, no matter how raw the concatenation looks. The same question flips the verdict the other way if any lower-role route can construct the query. |
| F-111 | A save_post handler without its own nonce/capability check is not automatically cross-role reachable: the handler fires only inside request paths that already carry core's own CSRF gates (the editpost nonce on post.php, the shop-order meta path in WooCommerce), which a forged or low-role request cannot pass. Bound the actor set by enumerating every path that can fire the hook BEFORE spending a dynamic cycle; the missing plugin nonce is defense-in-depth, and a finding needs a path that avoids the core gate. |
| F-112 | An ungated nopriv AJAX handler whose echo passes through unconditional numeric coercion (floatval inside number_format before echo) has no content channel: reflected-XSS over it is closed even though the handler itself never checks anything. Verify the coercion covers EVERY return path including error strings from the remote-fetch helpers, then spend one anonymous probe with hostile parameters and one bogus-action control - not a full hypothesis cycle. |

## 2026-12-18 additions (T228 pass, class-level)

| F | Lesson |
|---|---|
| F-113 | Nonce-mint surface analysis: a nonce-only handler is as strong as the set of pages that mint the nonce; grep every wp_create_nonce site and check each minting page capability before judging the handler; a capability-mapping function (read -> custom cap) quietly widens who holds a cap, so verify effective caps per role at runtime instead of reading menu registrations. |
| F-114 | Python urllib login harness in a lab: a redirect-following opener loses the WordPress session (bounce back to wp-login.php, no auth cookies kept); use a no-redirect opener, GET wp-login.php first so the cookie jar receives the server-issued test cookie, POST credentials, then GET the target explicitly, and verify a session marker in the page before trusting any authenticated result. Also: JSON-escaped settings URLs hide tokens from suffix-requiring regexes, which then match unrelated per-feature tokens and make valid tokens fail as invalid. |

## 2026-12-19 additions (T229 pass, class-level)

- An allowed-tags "widening" line in a content sanitizer can be inert: a kses entry whose
  attribute spec is malformed does not actually admit the tag. The tag name appearing in
  the allow array is not proof - send a canary through the real submission path and read
  the stored bytes before concluding that a sanitizer widened anything.
- An upload write that bypasses the core upload handler can still be self-cleaning: a
  post-write attachment-type check that deletes the attachment and its parent post on
  failure turns a successful write into zero artifacts. Read every check AFTER the write,
  not only the gates before it; an upload verdict stops at the sniff only once the
  post-write validation is accounted for.
- An extension whitelist that admits a markup format behind image-content sniffing is
  closed by the sniff, not by the whitelist: genuine markup dies at the sniff, signature
  polyglots die at the attachment-type check, and image-signed executables store only
  under a non-executable extension. Name the control that closed the class, not the one
  that looks weakest.
- An endpoint that echoes an anti-spam challenge answer under a nonce minted in the page
  footer makes the challenge decorative: any visitor can mint that nonce, so a "protected"
  value the page itself distributes is public. Establish who can mint the token before
  rating a nonce gate as a control.
- Quotes surviving a write-side text sanitizer do not make a stored echo XSS: break-out
  requires an attribute or tag boundary at the render position, and a tag-stripping
  sanitizer removes exactly those characters. Map the precise output position (text node
  vs attribute) of every echo of the stored value before rating the lead.
- A destructive handler with no in-handler capability check is closed by its nonce mint site, not by
  the absence of a check: trace WHERE the nonce is minted and who can render that page before rating
  the lead. Verify live that the low role cannot obtain it (page 403, nonce string absent from the
  page HTML, handler refusal) and that an administrator control with the page-minted nonce executes.
- A vendor's hardening fix marks the CLASS, not the file: sibling unsafe sinks in files the fix never
  touched are real only if an attacker-controllable write path feeds them. Enumerate every writer of
  the sink's input bytes; a sink fed solely by the plugin's own serialize() of internal values is a
  dead end, and the census of writers outranks the sink's rawness.
- A create-route permission guard of the shape `$object && 0 !== $object->get_id() && !cap(...)` is
  NOT ungated when the model's id property is uninitialized (`protected $id;` with no default): for a
  new object `get_id()` returns null, `0 !== null` is TRUE under strict comparison, and the capability
  branch runs for every caller. The intended "skip the gate on create" branch fires only on an exact
  int 0, which never occurs. Read the property declaration next to the guard and test create routes by
  dispatch, never by reading the TRUE branch.
- Routes registered through a parent controller's register_routes (a WC CRUD subclass, for example) are
  invisible to a role-matrix harness that enumerates literal register_rest_route calls: its per-route
  rows come back as bare-namespace 404s for every role. Treat such a matrix as uninformative rather
  than clean, and dispatch the requests yourself.

## Update 2026-12-19
- A changelog line that reads only "security update" can cover nothing but a bundled
  vendor SDK version bump. Diff the adjacent release pair before treating a head release
  as the vendor's own security sweep: if the plugin-owned files did not change, the
  feature code shipped in the same window has never been audited by anyone - which makes
  it the interesting surface, not a cooled one.
- A front-end endpoint pair that looks like a gift (a nopriv writer plus a nopriv endpoint
  that mints the very nonce the writer checks) is a pointer, not a surface: read the first
  statement of the shared handler before spending a lab cycle. A premium/license gate
  placed ahead of everything else makes the whole chain dead on a stock free install, and
  one anonymous request with a fully valid-shaped body confirms it for good.
- A lab probe against a REST route on a plain-permalink install must use the
  ?rest_route= form: the /wp-json/ path form answers the theme's 404 page and can be
  misread as "route not registered". Discard the mis-shaped run and say so.
- A role-admission option that names lower roles ("allow editors/authors") is fail-closed whenever the menu page capability is hardcoded in the add_submenu_page call: the option can toggle menu DISPLAY only, never the capability core enforces on the URL. Read the capability argument, not the display condition, before writing a privilege-escalation hypothesis.
- A batch of changelog lines reading "Fix: Harden X with nonce and capability checks" IS a security release without a "Security:" prefix - apply the same ~2-week cooling rejection as a labeled one. The filter that keys on the Security word alone lets a just-audited plugin through on a technicality.
- An undefined-variable function call sitting in front of a sensitive sink (a config-file rewriter) is a functional defect, not a vulnerability, when it fails closed: the sink never executes. Record it as a functional note for the vendor and spend no lab cycle on it.

## Update 2026-12-19 (II)
- A form template that returns early on an unconfigured data state (no field definitions yet) can
  exit BEFORE its own hidden nonce/action inputs render - the endpoint then reads as "no nonce
  minted anywhere" when the real state is "the mint site needs the feature configured first".
  Flip the state through the product's normal configuration and re-run before recording the
  mint-site conclusion.
- Form field NAMES are a write channel of their own: values may pass a tag-stripping sanitizer
  while the POST key names become meta keys stored verbatim. Audit stored keys as attacker-chosen
  strings - they re-enter HTML as form field names and list headers - and check every key echo
  site for escaping, separately from the value escaping.
- A shortcode that accepts an object-ID attribute and re-points the global post must apply the
  same status and password checks as the canonical template it mimics; the low-level content
  getter bypasses the password form by design. Read what the canonical template checks, then
  verify the shortcode checks it before the first echo - and identify the lowest actor that can
  place the attribute before ranking the lead.
## 2026-12-19 addendum 7 (class-level)
- A plugin's REST submit route can enforce a media type: a 415 "unsupported media type" is a
  content-type guard, not an auth wall. Browsers always submit multipart/form-data; a lab client
  that sends urlencoded bodies gets the guard's error and can misread it as a closed route. Send
  the request in the shape the code reads (F-97 family), and when the real form carries no nonce
  field for anonymous visitors, do not POST an empty nonce parameter either - a present-but-empty
  token can trip the framework's cookie-nonce check on a request that would otherwise pass.
- A "link you followed has expired" reply right after extracting a fresh token means the
  extraction, not the session: check the extracted token's LENGTH against the format before
  reusing it, and never reconstruct a token from displayed output - capture the full match into
  the variable and print only a length. Discard the failed run's output rather than counting it.
- Target hypothesis ledgers must be written in the register builder's table format; prose-format
  rows are silently not indexed and the register then undercounts (verify the index row count
  grows by exactly the number of rows written after every ledger change).

## 2026-12-20 addendum 19 (class-level)
- A UA-string bot-detection gate silently voids every automated write test: stock curl UA
  reads as a crawler, handler returns success, table stays empty. Send a browser-shaped UA;
  an empty result that should have rows is the signature.
- Fresh-install option read through a defaults-merge may not exist: get_option returns false;
  array_merge over it fatals. Build the full default array explicitly when flipping one option.
- A role-matrix harness including a destructive route executes it at every passing role: the
  admin-row reset truncated the table mid-run. Sequence destructive calls LAST or exclude them.
- Plain-permalink lab: path-form REST URLs canonicalize to home (301/200 HTML) — always use
  ?rest_route=; a 200 on a POSTed REST path can be the front page, not the handler.
- esc_url with an explicit protocol allowlist strips angle brackets and double quotes at
  write: URL-shaped storage fields cannot carry tag payloads. Verify with HEX() byte reads.

## Update 2026-12-20 (III)
- A gate plugin whose guarded object is enforced by core anyway cannot yield an
  accepted-class finding from a gate bypass: check WHO owns the real boundary before
  spending a hypothesis. A WooCommerce checkout-forcing plugin's gate is a UX funnel;
  core's own guest-checkout setting rejects anonymous orders at process_checkout()
  whenever guest checkout is disabled, so a wc-ajax bypass equals core default
  behavior, not a crossing. Triage question: "if this plugin vanished, would the
  boundary still hold?" — if yes, the bypass is a functional note for the vendor.

## Update 2026-12-20 (IV)
- Advisory-history lane closure rule (L-047): a consecutive sweep of one
  defect class in the changelog head plus a frozen lineage means the
  sibling-sink census decides — map each nonce's MINT SURFACE (who can open
  the page that prints it) and each unescaped sink's author role; bundled
  library REST surfaces behind default-off flags are dead code. Close at
  triage when every remaining sink fails the accepted-actor clause.
- A stale "404 UNVERIFIED" advisory record converts to verified
  never-in-database at one request per row, only under a control that
  passes in the same batch (L-048): the control is a per-batch property.

## Update 2026-12-20 (V)
- L-049: A recency-biased listing draw (browse=updated) returns ONLY plugins
  updated within the last day, so a dormancy floor (45d no-release) filters
  that draw to zero rows by construction — the floor is undefinable on the
  draw, not violated per row. Apply lane floors only to draws that carry
  release age, or compute release age in the decision-time re-check.
- L-050: The Patchstack DB page and the wp.org plugin API can disagree by
  one release (DB shows the previous head). Take wp.org as authoritative for
  version identity; the DB page answers installs/VDP/advisories only.

## Update 2026-12-20 (VI)
- L-051: Block-attribute to generated-CSS pipelines are their own injection
  context. The selector position usually carries NO escaper while value
  positions carry HTML escapers (esc_attr leaves the whole CSS breakout set
  intact), so the strongest-looking defense in the file can be the wrong
  grammar entirely. Signature: a class attribute concatenated into a selector
  inside a style builder reached from wp_head/wp_footer via parse_blocks().
  Reproduce with one anonymous GET reading the plugin's own style tag; name
  the emission branch conditions - a payload in a block whose attributes the
  builder ignores emits nothing and reads as "no sink".
- L-052: An HTML-tag breakout payload dying at save-time kses is a finding
  boundary, not a failed exploit: for roles without unfiltered_html the
  stored bytes can never contain the tag sequence, so the class is CSS-only
  and the impact claim must say so. Record the control that stripped it - a
  defensible ceiling beats an implied one.
- L-053: When a security fix rewrites a template loader, diff the loader against the pre-fix code and re-run the feature end-to-end, not only the fixed boundary: setup_postdata() does not assign the global post variable, so a fix that stops assigning it silently re-keys every gate evaluated through the content template to whatever post the main query resolved - a gate the visitor can steer with a public post id. The observed shape was a security function whose new permission branch missed one parent state while the refactor broke the feature's own context; both shipped in the same release.

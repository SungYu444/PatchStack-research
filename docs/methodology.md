# Research methodology (generic)

A phase-gated, approval-first workflow for authorized vulnerability research on
WordPress plugins/themes, disclosed through a coordinated vulnerability disclosure program.

## Phases
1. **Inventory** — read-only environment and capability assessment.
2. **Lab build** — isolated loopback lab; supply-chain-verified tooling; verified snapshot/restore.
3. **Target selection** — current program rules fetched live; eligibility checks with citations; ranked shortlist.
4. **Acquisition** — official artifact only; hash recorded; original frozen; working copy for analysis.
5. **Attack-surface mapping** — REST/AJAX/route inventories as tables (route, callback, authorization, inputs, flags). Mapping never concludes.
6. **Hypothesis testing** — OBSERVE → HYPOTHESIS → TRACE → EXPERIMENT → ANALYZE → DISPROVE → DOCUMENT. Loopback only, role-matrix tested.
7. **Validation** — reproduction on a clean stock install (no lab modifications) before any finding is called confirmed; false-positive challenge mandatory.
8. **Reporting** — structured analysis documents; disclosure only via the program, after human approval.

## Division of labor
Static analyzers and delegated workers generate *hypotheses*; a single reviewing agent owns
security conclusions and disproof attempts. Mechanical inventories (route/handler tables,
capability/nonce maps) are delegated; interpretation is never delegated.

## Evidence standard
Exact version, code path, prerequisites/role, reproduction steps, HTTP request + response or
state change, demonstrated impact, root cause, stock-install reproduction, disproof attempt,
and program-scope justification — for every confirmed finding.

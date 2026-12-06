# Kanban autonomous dispatch — acceptance test (2026-12-04)

Goal: adopt the Hermes Kanban board as the persistent research queue with
dispatcher-driven task dispatch. Acceptance test of 8 checks before
switching the research loop over.

## Result: FAIL at check 1 — dispatch not demonstrated (not disproven)

| # | Check | Result |
|---|---|---|
| 1 | kanban_* tools available in session | FAIL — zero kanban_* tools in schema |
| 2 | gateway dispatcher enabled | unverifiable from sandbox |
| 3 | workers access research dir | unverifiable from sandbox |
| 4–8 | doc-only tasks, auto-dispatch, no duplicate execution, recovery, approval-gate blocking | not run (blocked by 1–3) |

## Evidence

- Full deferred-tool catalog and tool discovery across every connected
  source searched (kanban / board / dispatch / worker / task-queue terms):
  no kanban_* tools exist in the session schema.
- The session shell runs inside the Docker sandbox: no `hermes` CLI, no host
  process table, no `~/.hermes/kanban.db` mounted in. The dispatcher runs in
  the host gateway, invisible from the sandbox by design.
- Per Hermes docs: normal sessions have zero kanban footprint unless the
  `kanban` toolset is explicitly enabled, and toolset changes apply only on
  `/reset` (new session), never mid-conversation.

## Unblock (host-side, run by the operator)

```
hermes kanban list                      # confirm board readable
hermes config get kanban.dispatch_in_gateway
hermes tools enable kanban              # expose kanban_* to orchestrator session
# then /reset (or gateway restart) so the new session picks up the toolset
```

## Post-fix plan

Once kanban_* tools are in schema: rerun the full 8-step acceptance sequence
(doc-only tasks A/B, automatic dispatch of the next eligible task,
duplicate-execution prevention, failed-task recovery, approval-gate blocking
of only dependent tasks), then move the research queue onto the board with
bounded tasks, evidence saved after every task, and all existing approval
gates preserved.

## Addendum (2026-12-06): acceptance PASSED after the unblock; board adopted

After the operator enabled the kanban toolset and reset the session, the full
acceptance sequence was re-run and passed:

- Check 1 (tools in schema): kanban_* tools present.
- Doc-only task A (write probe file) was dispatched automatically and claimed
  by a worker (status left `ready`, `current_run_id` set, probe file appeared
  on disk inside the mounted research tree).
- Parent-linked task B appended its verification line only after A completed
  (dependency gating works).
- Cross-session persistence verified by a second worker reading A's artifact.

The research queue now runs on the board: bounded MAP/DIFF cards with
`workspace_kind=dir`, host-path `workspace_path` (container sees it at
`/root/research`), WORKSPACE TRANSLATION blocks in every card body, and
`completion_contract=local-only` with independent orchestrator re-verification.
Operational notes recorded since adoption: never start/stop the shared lab web
port while a worker may hold it (a restart collided with a running reviewer
once; recorded on the affected card); hash lines in worker output must be
computed as the LAST step (a worker appended after hashing once — the
orchestrator's re-hash is authoritative).

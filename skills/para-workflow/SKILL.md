---
name: para-workflow
description: Orchestrate simple or phased plans through execution, PR preparation, review, summary, merge and archival, with resumable evidence and optional auto mode.
---

```text
para-workflow
para-workflow --auto
para-workflow --phase=N
para-workflow --skip-review
```

## Orchestration

The parent alone owns context updates, decisions, gates, commits and branch management, PRs and lifecycle transitions including cleanup. Apply each skill's parent steps here. Delegate heavy reads, implementation, checks, reviews, fixes and summaries to a fresh subagent per assignment when permitted and available. Otherwise work inline in the same scope with targeted reads and filtered results. Preserve independent review requirements.

- Send only primary and checkout roots, task/phase, exact target, requirements, allowed writes and input/output paths. Omit inherited chat when possible. Workers verify the assigned target before acting. No nested delegation, commits, context state updates or extra authority. Serialize writes.
- Request target, paths, outcome, check evidence and gaps in at most 200 words. No logs or patches. Verify identity, effects and gates with targeted checks. Never advance on worker claims alone. For stale, failed or interrupted work, confirm the worker stopped and reconcile files, state and history before retry.

## Run or resume

Read primary `context/context.md`, relevant plan sections and `../para-init/references/context-schema.md`. Resolve ambiguous task/root before writes. For simple tasks apply `../para-init/references/simple-plan-binding.md` even on legacy recovery. Persist and reread `execution.plan` before execution and require `para-execute` to verify it before implementation. If ../para-init/references/simple-plan-binding.md is not available, stop until exact binding is reconciled. Use top-level execution evidence, null current_phase and reject `--phase`. For phases use master/phase records and verify predecessor merges first.

If ../para-init/references/context-schema.md is not available, preserve context and record the evidence below. Unknown evidence blocks dependent steps until recovered.

Before advancing, persist and reread each step's evidence in primary context. Preserve unrelated fields and simple `execution.plan`. Record workflow mode/current_step/current_phase/started, branch/base/commit, PR identity, review {status,target,mode}, summary path and verified merge. Do not defer writes. Reconcile Git/GitHub and reuse verified effects, direct skill results, design decisions and existing authorization. Read only current evidence and refresh merge eligibility.

1. **Execute.** Use `para-execute` for this task/phase through validation and commits.
2. **Prepare PR.** This step owns PR creation for workflow runs. Push the branch. Query repository/head/base and reuse the matching PR. Create only if absent and reconcile uncertain responses before retry. Record identity. Describe problem, objective, outcome and validation without local-only links.
3. **Review.** Use `para-review --pr` with PR identity. Coordinate fixes and affected checks, push verified changes before each new round and establish eligibility for the resulting head. Respect five-round and repeated-blocker limits. Record explicit `--skip-review` against this target. Checks and merge authorization still apply.
4. **Summarize.** Use `para-summarize` for this task/phase. Record its path without marking completion.
5. **Merge.** In a separate tool call parse saved primary context JSON. Verify PR identity, review status/target, mode (independent or explicit self/user override) and summary against this task and current head. Require explicit success. Errors and missing or stale records block merge. Never combine merge with context updates or verification. Confirm authorization and query required checks for this head. Require success. Use `gh pr merge --match-head-commit <validated-sha>` with the supported method. On mismatch reconcile and re-establish eligibility. Never bypass checks or retry unguarded. Verify remote merge before marking merged. A queued merge remains pending.
6. **Phase cleanup.** After each verified phase merge and summary run `para-archive --phase=N` now. Independently verify recorded cleanup evidence and absence of every phase worktree from `git worktree list --porcelain` before phase completion, fetching updated base or advancing. Stop and report blockers.
7. **Final archive.** Once the whole task is verified merged and summarized, run `para-archive` now. Archive completed plans and context snapshot, remove only verified clean task worktrees and reset task state only after cleanup succeeds. Independently parse the task-bound receipt before reporting completion. Verify all of the following.
   - Snapshot records verified merge and summaries. For simple tasks exactly one receipt plan source equals the snapshot's immutable `execution.plan`.
   - Every simple/phase execution plan has an archived copy matching receipt SHA-256. No completed plan remains in fresh `active_context`.
   - Receipt worktrees exactly cover the union of simple and phase paths including prior cleanup evidence. Each is absent from `git worktree list --porcelain`. Preserve and identify unrelated plans/worktrees.

## Authorization and failures

Ask before merge and next phase unless authorized. `--auto` authorizes both this run without waiving gates. Record only explicit user overrides.

Block dependents on failure or uncertainty. Repair within scope, reconcile conflicts and resume from verified state. Repeat repairs/searches only with new evidence or hypothesis. Otherwise retain the gap for focused investigation or replanning within skill boundaries. Poll pending CI/merge or transient failures with bounded backoff. Ask only for unresolved authorization or design choices. Never skip downstream invariants.

Preserve recovery state on interruption or failure. Pending or failed archive/cleanup means incomplete. Report phase results, merged PR links, validation, receipt and exact remaining paths or evidence.

---
name: para-execute
description: Execute the active plan by creating an isolated git worktree and tracking todos. Supports simple and phased plans with TDD-first commit-per-todo discipline.
---

```text
para-execute
para-execute --phase=N
para-execute --no-worktree
```

## Parent preparation

1. Resolve the primary checkout via Git worktree metadata. Read task constraints and selected steps from the plan identified by primary `context/context.md`. For simple tasks apply `../para-init/references/simple-plan-binding.md` and persist/reread `execution.plan` before implementation. If ../para-init/references/simple-plan-binding.md is not available, stop unless exact binding exists. Reject `--phase` for simple tasks.
2. For phased work use explicit master/phase records without setting `execution.plan`. Select requested/current phase and verify prerequisite merges in the selected base.
3. Resolve remote and base branch, fetch and record starting SHA. Preserve unrelated dirty files. Verify identity before reusing a matching branch/worktree. Otherwise ensure `.para-worktrees/` is ignored and create `.para-worktrees/{task-name}` on `para/{task-name}` from that base (append `-phase-N` for phases). With `--no-worktree`, create/reuse the branch here only if switching preserves work.
4. Extract todos only from Implementation Steps checkboxes. Without a plan recommend `para-plan`. Resolve missing or ambiguous steps/contracts first. Preserve metadata. Record simple `execution_branch` or phase `branch`, plus corresponding `worktree_path` and `execution.base`.

See `../para-init/references/context-schema.md` for roots, fields and evidence. If ../para-init/references/context-schema.md is not available, preserve metadata and record active plan, branch/worktree, base, commit/check evidence and timestamp. Never infer review or merge.

## Commit per todo

The checkbox text from the plan IS the commit message. Use it verbatim except formatting cleanup.

Even in direct mode, assign one todo at a time to a fresh subagent when allowed and available. Pass primary and checkout roots, branch/HEAD, requirements, plan and source paths and write scope. Omit inherited chat when possible. No nested delegation, commits, context writes or lifecycle actions by workers. If delegation is disabled or unavailable, perform worker steps inline with narrow reads and filtered checks.

1. **Worker.** Verify checkout, HEAD and assigned scope before editing. Inspect named source, relevant research, contracts and prerequisites. Distinguish environment failures from defects. Edit only assigned files in the execution checkout. Stub only as needed, never replace working code.
2. For testable behavior observe meaningful test failure (RED) and record command/result. Existing passes cannot establish RED. Implement (GREEN), run required checks and regressions. For untestable docs/config record structural or manual validation. Defer future tests to pending work. Keep required suites green across commits and merges.
3. Return target, changed paths, check commands/results and gaps in at most 200 words. No patches or logs.
4. **Parent.** Verify target, scope and validation against checkout and check evidence. Delegate reruns of uncertain checks. For failed, interrupted or stale work, confirm worker stopped and reconcile files, history and state before retry. Commit the change with checkbox text only after checks pass. Never initialize with an empty commit.
5. Mark the todo complete only after commit succeeds. Reconcile changed context, preserve unrelated fields and record SHA and validation in primary context. On write failure inspect history before recovery to avoid duplicate commits.

Block dependents on failure. Continue independent work. Reuse decisions unless contradicted by source, missing contracts or unexplained failures. Record resolved gaps once. Retry repairs/searches only with new evidence or a changed hypothesis. Use bounded backoff for transient failures. Otherwise preserve verified state, failed action/result and unresolved fact for targeted investigation or replanning.

Return commits, validation and gaps. Leave push, PR preparation, review, merge and archive to `para-workflow`.

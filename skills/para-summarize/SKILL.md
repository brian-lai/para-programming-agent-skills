---
name: para-summarize
description: Summarize actual branch changes and validation for a task or phase, preserving unmerged work and returning the report to its caller.
---

```text
para-summarize
para-summarize --phase=N
```

1. **Parent.** Resolve primary context, active plan, execution checkout and requested/current phase. Ask only if ambiguous. Even standalone, assign one summary to a fresh subagent if available and allowed. Send roots, requirements, branch/base/head, evidence and output paths. Omit inherited chat when possible. No nested delegation, commits, context state updates or lifecycle actions by workers. Serialize writes. If delegation is disabled or unavailable, work inline with filtered evidence.
2. **Worker.** Verify the target. Inspect committed changes against PR base or recorded/resolved base via merge-base, even with `--no-worktree`. A working-tree diff misses commits. For deleted merged branches recover PR diff/commits. Flag missing evidence.
3. Write only the assigned summary file in primary `context/summaries/YYYY-MM-DD-task-name[-phase-N]-summary.md` using `assets/summary-template.md`. Distinguish implementation, validation, merge and archive. Include only observed results and measurements. Return target, path, outcome, checks and gaps in at most 200 words. No logs or diff.
4. **Parent.** Verify target, summary path and evidence. For stale, failed or interrupted work confirm worker stopped and reconcile files and state before retry. Preserve context, append/deduplicate path in completed_summaries, record execution.summary and timestamp. This does not mark work merged or remove active plans.
5. Return to the orchestrator or report the summary link and missing prerequisites standalone. Leave publishing and later steps to `para-workflow`.

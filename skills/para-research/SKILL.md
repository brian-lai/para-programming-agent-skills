---
name: para-research
description: Investigate relevant code, contracts and uncertainties before planning; produce a compact research snapshot with evidence and freshness guidance.
---

Investigate the facts needed to plan the requested change. Research is read-only except for primary-context artifacts.

## Usage

```text
para-research <task> [--scope=<area>] [--specs]
```

1. **Parent.** Resolve task and primary context. Even for direct calls, assign one scoped investigation to a fresh subagent by default when permitted and available. Pass primary and checkout roots, revision, requirements, flags, source, template and output paths. Omit inherited chat when possible. If unavailable or disallowed, use the same scope inline with targeted reads and filtered results.
2. **Worker.** Verify the revision. Read existing research and project guidance first. Inspect affected code, contracts and tests. Write only the assigned research file. No nested delegation, commits, context state updates or lifecycle actions.
3. Resolve implementation decisions with verified paths/symbols, nearby patterns, contracts and validation commands. Record decisions/rationale and material prerequisites, distinguishing observed availability from assumptions. Follow relevant call/data paths and failure handling. `--scope` bounds exploration; `--specs` emphasizes interface contracts. Read adjacent components only when they affect a decision. Reuse existing specs; distinguish observed behavior from inference.
4. Stop when remaining unknowns would not change scope, design or validation. For unresolved consequential gaps, record the next focused check rather than claiming exhaustive coverage.
5. Preserve the actionable findings rather than the exploration log. Link supporting evidence with a reason to reopen it; label proposed paths and unresolved gaps. Write `context/data/YYYY-MM-DD-task-name-research.md` using `assets/research-template.md`. Include the inspected revision, relevant source paths/symbols, decisions supported by evidence, gaps and freshness conditions. Omit irrelevant sections and long file inventories.
6. Return revision, path, key decisions, evidence and gaps in at most 200 words. No logs, transcripts or file dumps.
7. **Parent.** Verify revision, artifact and decision evidence with focused checks. Ask only about material uncertainty the evidence cannot resolve. For stale, failed or interrupted work, confirm worker stopped and reconcile files and state before retry. Serialize writes. Parse primary context before updating it. Preserve existing/unknown fields, append and deduplicate research_docs, and update last_updated. Malformed or concurrently changed state requires reconciliation. Report the artifact and planning-relevant findings; recommend the `para-plan` skill.

Research is a snapshot. Reopen sources when the revision/scope changed or a decision lacks evidence; the document does not promise to eliminate future exploration.

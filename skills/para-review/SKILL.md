---
name: para-review
description: Independently review a plan or existing PR against requirements and evidence, with target-bound results and a capped correction loop.
---

Review the requested artifact for consequential defects. Return the result to the caller; workflow owns subsequent lifecycle steps.

## Usage

```text
para-review --plan
para-review --plan=path/to/plan.md
para-review --pr
para-review --pr=123
para-review --approve
```

## Target and delegation

1. **Parent.** Resolve primary context and explicit/active plan or existing PR. Pin plan and all sub-plans by path and content digest, or verify repository/head/base and record PR head SHA. Without a PR recommend `para-workflow`. Direct review never creates one.
2. Spawn a fresh subagent as independent reviewer each round when available and permitted, including direct calls. Send roots, pinned target, requirements, artifact and evidence paths or PR identifiers and compact issue ledger. Omit inherited chat when possible and disclose conversation limits. Never send full diffs or logs. Prior issues may bias even fresh reviewers. For independence never continue a previous reviewer or use an author or fixer.
3. If independent review is unavailable, disclose it. A scoped inline self-review is advisory without explicit user override. Never fabricate independent approval.
4. **Reviewer.** Verify the target. Inspect pinned plans or fetch the pinned diff, relevant source and check results yourself. Keep source, context and Git metadata read-only. Run write-requiring tests in disposable scratch. Host read-only enforcement is optional and needs no report or override. Never claim technical enforcement without evidence.

All workers must stay within assigned permissions. No nested delegation, commits, context state updates or lifecycle actions. Return target, verdict or outcome, evidence and gaps in at most 200 words total. Prioritize blockers with source pointers. No logs or patches. If findings overflow, flag uncovered scope and withhold approval until focused follow-up covers it. Parent verifies target and evidence before accepting results. For failed, interrupted or stale work, confirm worker stopped and reconcile files, history and state before retry.

## Evidence rubric

For each finding provide location, trigger, violated requirement, impact and supporting evidence. Label uncertainty and the check needed to resolve it. Classify:
- **MUST FIX:** a demonstrated correctness, security, data-preservation or required-contract defect that blocks proceeding.
- **SHOULD FIX:** a supported improvement with concrete benefit, without a blocking violation.
- **NIT:** an optional preference; never block for style alone.

Check applicable boundaries, failure/recovery paths, scope, acceptance criteria, validation and maintainability. Plan reviews check whether an executor without the planning conversation can locate changes, follow decided behavior, validate results and recognize material mismatches; name concrete missing information. Verify implementation readiness and mergeable phases. PR reviews check actual changes against the plan and meaningful regression coverage. Command/result evidence can support RED→GREEN; commit order alone cannot prove TDD. No persona/title is evidence of review quality. Return APPROVED after complete review with no MUST FIX remaining. Never invent changes.

## Correction loop and convergence

Parent presents findings with stable issue IDs. For supported fixes use separate fresh workers serially under the same handoff rules, one fix and its checks at a time. Permit edits only to assigned plan files or implementation paths in the selected checkout. If delegation is unavailable or disallowed, apply the same scoped fix inline. Parent verifies changes and checks, handles authorized commits, updates the issue ledger with disposition and evidence and requests fresh review only after verifying the updated target. For PRs coordinate any authorized push with the caller first. Focus subsequent investigation on corrections and affected interactions, retaining original requirements and still-valid evidence. Recheck after material fixes; a changed target still needs fresh approval. Resolve unsupported findings explicitly with evidence.

**5-round maximum:** Escalate unresolved blockers after five rounds. If two consecutive rounds produce the same MUST FIX issues, escalate immediately with the remaining evidence and options to revise, continue, or explicitly override. Never silently skip a failed gate.

Record plan approval against plan digests in progress notes. For a PR write execution.review as {status, target, mode} at the task/phase evidence location: status approved/changes_requested/overridden; target = reviewed head SHA; mode independent/self/user. Preserve unrelated metadata. Approval does not transfer to a changed head; verify resulting head and required checks after fixes. Missing or ambiguous execution identity requires reconciliation before writing.

`--approve` is an explicit user override for the identified target. Record overridden/user separately from independent approval and return it to the caller. It does not waive required checks or merge authorization. Never supply this flag on the user's behalf to bypass findings.

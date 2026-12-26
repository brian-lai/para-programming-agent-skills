#!/usr/bin/env bash
# Static contract only. Verifying actual dispatch requires a live host.
set -euo pipefail
cd "$(dirname "$0")/../.."
python3 - <<'PY'
import re
from pathlib import Path

# Each installed skill can be used directly, without loading workflow.
handoff = {
    'fresh worker': r'fresh (worker|subagent|reviewer)',
    'chat exclusion': r'(without|omit|no|exclude) [^.]*chat',
    'target by reference': r'roots?[^.]+(target|revision|head)[^.]+paths',
    'bounded evidence': r'\d+ words',
    'log exclusion': r'(no|never|without|omit|exclude) [^.]*logs',
    'no recursion': r'no nested delegation|never delegate',
    'no worker commits or state writes': r'(no|never)[^.]*commit[^.]*context',
    'inline fallback': r'inline',
    'stale result recovery': r'stale[^.]*reconcile[^.]*retry',
}
roles = {
    'workflow': r'parent alone[^.]*context[^.]*gates[^.]*cleanup',
    'research': r'only[^.]*research (file|artifact)',
    'plan': r'only[^.]*plan[^.]*spec',
    'execute': r'one todo[^.]*fresh (worker|subagent)',
    'review': r'reviewer.{0,100}(fetch|read|inspect)[^.]*diff',
    'summarize': r'only[^.]*summary (file|artifact)',
}
missing = []
for skill, scope in roles.items():
    body = Path(f'skills/para-{skill}/SKILL.md').read_text().split('---', 2)[2]
    text = ' '.join(body.lower().split())
    checks = {**handoff, 'stage scope': scope}
    if skill == 'workflow':
        checks['single writer'] = r'serialize writes|one writer'
    if skill == 'execute':
        checks['parent commits'] = r'parent.{0,400}commit the change'
    if skill == 'review':
        checks['separate correction worker'] = r'separate[^.]*worker[^.]*fix'
        checks['independence gate'] = r'self-review[^.]*(override|advisory)'
    gaps = [name for name, pattern in checks.items() if not re.search(pattern, text)]
    if gaps:
        missing.append(f"para-{skill} lacks {', '.join(gaps)}")
if missing:
    raise SystemExit('\n'.join(missing))
print('PASS scoped delegation, return limits and stage ownership')
PY

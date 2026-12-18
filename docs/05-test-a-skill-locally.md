# 5. Test a skill locally

Validation checks a skill's structure; testing with the target client checks whether its instructions are useful in practice.

## Validate the folder

```bash
./scripts/validate-skill.sh path/to/skill
```

Fix errors before installation. Validation is intentionally lightweight and does not prove that the skill is safe or that every client supports every feature.

## Install

For personal use, copy the folder under `~/.claude/skills/`. For a project, copy it under `.claude/skills/`. Preserve the skill folder name and its `SKILL.md`. Check current Claude Code documentation for any version-specific behavior.

## Exercise behavior

1. Restart or refresh Claude Code if necessary.
2. Invoke the skill explicitly with `/skill-name`.
3. Give it a representative task and check the output against the instructions.
4. Try an edge case or missing input and see whether it asks an appropriate question.
5. Try a clearly unrelated request and check that the skill does not overreach.
6. If it uses resources or scripts, verify those paths and test helper scripts only with disposable, non-sensitive data.

Review results rather than relying on a single successful response. Revise unclear instructions, then repeat the same cases to compare behavior. Do not claim testing that has not been performed.

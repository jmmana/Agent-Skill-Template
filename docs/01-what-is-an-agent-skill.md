# 1. What is an Agent Skill?

An Agent Skill is a folder containing a `SKILL.md` file and, optionally, supporting references, examples, or scripts. It gives an AI agent reusable instructions for a focused task. The [Agent Skills standard](https://agentskills.io/) describes a portable format intended to work across compatible tools; clients may implement optional behavior differently.

## Skill, `CLAUDE.md`, or prompt?

- Use a **skill** for reusable, task-specific expertise that should be made available when relevant or explicitly requested.
- Use **`CLAUDE.md`** for project context and conventions that should apply broadly to work in that repository.
- Use a **normal prompt** for a one-time request that does not need a reusable package.

Keep skills focused, and avoid copying general project instructions into every skill. A skill can refer to project context rather than replacing it.

## Required structure and frontmatter

A skill needs a directory and a `SKILL.md` file. Its first content must be YAML frontmatter, delimited by `---`, with non-empty `name` and `description` fields:

```markdown
---
name: release-notes
description: Drafts release notes from verified changes and repository conventions.
---

# Release notes

Review the changes, group them by user impact, and verify every claim.
```

Use a unique lowercase kebab-case name of no more than 64 characters, matching the folder name. Keep the description specific about the task and when to use the skill. Agents use that description to discover or select relevant skills, so it is important metadata—not merely a summary for humans.

## Invocation

In Claude Code, use `/release-notes` to invoke a skill explicitly. Depending on the client and configuration, a skill may also be selected when a request matches its description. Check the current client documentation for details.

## Optional resources

Put supporting files alongside `SKILL.md`, such as `references/`, `examples/`, and `scripts/`. Link to local material from the skill and keep the main instructions concise. See [Add references and scripts](04-add-references-and-scripts.md).

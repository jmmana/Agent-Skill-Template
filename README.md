# Agent Skill Template

[![Validate skills](https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml/badge.svg)](https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml)
[![License](https://img.shields.io/github/license/jmmana/Agent-Skill-Template)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/jmmana/Agent-Skill-Template?style=flat)](https://github.com/jmmana/Agent-Skill-Template/stargazers)

## Create reliable Agent Skills

A professional starter kit for creating, validating, testing, packaging, and distributing Agent Skills for Claude Code and compatible AI tools.

> Copy a template. Describe a capability. Validate it. Install it locally. Share it with your team.

| Templates | Validation | Runtime | License |
|---:|---|---|---|
| 3 | Automated with GitHub Actions | Claude Code / Agent Skills | Apache-2.0 |

## Why this exists

A good skill is more than a prompt. It is a reusable package combining clear instructions with optional references, examples, and scripts. This repository provides the structure and guardrails so a new skill is understandable, portable, and maintainable from its first commit.

## Skill lifecycle

```mermaid
flowchart LR
    A[Define capability] --> B[Create SKILL.md]
    B --> C[Add references and scripts]
    C --> D[Validate]
    D --> E[Test in Claude Code]
    E --> F[Package and publish]
```

## Quick start

```bash
git clone https://github.com/jmmana/Agent-Skill-Template.git
cd Agent-Skill-Template
./scripts/create-skill.sh my-skill
./scripts/validate-skill.sh skills/my-skill
./scripts/package-skill.sh skills/my-skill dist
```

Install globally for Claude Code:

```bash
mkdir -p ~/.claude/skills
cp -R skills/my-skill ~/.claude/skills/
```

Then start Claude Code, run `/skills`, and invoke it with `/my-skill`.

For one repository only, use `your-project/.claude/skills/my-skill/SKILL.md`.

## Choose a template

| Template | Best for | Includes |
|---|---|---|
| Basic | Focused instructions | `SKILL.md` |
| Advanced | Repeatable workflows | References, examples, scripts |
| Plugin | Distribution | Plugin metadata and namespaced skills |

## The essential file

```markdown
---
name: my-skill
description: >
  Explain what this skill does and when Claude should use it.
---

# My Skill

## Purpose

Describe the outcome this skill provides.

## When to use

Use this skill when the user asks for...

## Instructions

1. Inspect relevant context.
2. Follow the workflow.
3. Validate the result.
4. Report assumptions and risks.

## Rules

- Do not expose secrets.
- Do not modify unrelated files.
- Ask before irreversible actions.

## Output

Describe the response format.
```

The `description` helps Claude decide when the skill is relevant. Keep names lowercase and kebab-case.

## Repository architecture

```mermaid
flowchart TB
    T[templates/] --> B[basic-skill]
    T --> A[advanced-skill]
    T --> P[plugin-skill]
    S[scripts/] --> G[create]
    S --> V[validate]
    S --> Z[package]
    W[GitHub Actions] --> V
```

## Local installation

macOS/Linux:

```bash
mkdir -p ~/.claude/skills
cp -R path/to/my-skill ~/.claude/skills/my-skill
```

Windows PowerShell:

```powershell
New-Item -ItemType Directory -Force "$HOME/.claude/skills"
Copy-Item -Recurse "path/to/my-skill" "$HOME/.claude/skills/my-skill"
```

## Quality checklist

- [ ] Precise name and description
- [ ] Actionable, ordered instructions
- [ ] Confirmation before destructive actions
- [ ] No secrets or private data
- [ ] Validator passes
- [ ] Tested with a realistic request
- [ ] README and examples explain usage

## Documentation

- [What is an Agent Skill?](docs/01-what-is-an-agent-skill.md)
- [Create your first skill](docs/02-create-your-first-skill.md)
- [Write effective instructions](docs/03-write-effective-instructions.md)
- [Add references and scripts](docs/04-add-references-and-scripts.md)
- [Test locally](docs/05-test-a-skill-locally.md)
- [Publish on GitHub](docs/06-publish-on-github.md)
- [Create a plugin](docs/07-create-a-plugin.md)
- [Common mistakes](docs/08-common-mistakes.md)

## Security

Treat a skill as executable guidance. Review scripts before running them, never commit credentials, constrain file operations, and require human confirmation for irreversible actions. See [SECURITY.md](SECURITY.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Apache-2.0. See [LICENSE](LICENSE).

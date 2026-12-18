# Agent Skill Template

[![Validate skills](https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml/badge.svg)](https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

A practical, dependency-light starter kit for creating, validating, testing, and sharing [Agent Skills](https://agentskills.io/) that work with Claude Code and follow the open Agent Skills standard. This repository is an educational toolkit—not a production skill.

## What is an Agent Skill?

An Agent Skill is a folder of instructions and optional supporting files that an AI agent can load when relevant. A skill packages repeatable expertise—such as a review checklist or a documentation workflow—so it can be discovered and reused without adding all of its instructions to every conversation.

Use a skill for reusable, task-specific guidance that should be available on demand. Put always-relevant project conventions in `CLAUDE.md`; use a normal prompt for a one-off request that does not need to be reused. A skill can complement `CLAUDE.md`, but should not duplicate general project instructions.

## Quick start

```bash
# Create ./my-review-helper/ with a starter skill and resource directories
./scripts/create-skill.sh my-review-helper

# Edit the skill, then validate its metadata, links, paths, and content
./scripts/validate-skill.sh my-review-helper

# Build my-review-helper.zip in the current directory
./scripts/package-skill.sh my-review-helper
```

The generator accepts lowercase kebab-case names (for example, `my-review-helper`). Read [Create your first skill](docs/02-create-your-first-skill.md) for a guided walkthrough.

## The required `SKILL.md`

Every skill has a `SKILL.md` file with YAML frontmatter followed by Markdown instructions:

```markdown
---
name: my-review-helper
description: Reviews a change for correctness, clarity, and missing tests.
---

# Review a change

Inspect the requested changes. Report actionable findings with file and line
references, then summarize any remaining risks.
```

Frontmatter must start and end with a line containing `---`. Include a valid `name` and a clear `description`. Keep the name lowercase kebab-case, at most 64 characters, and identical to the skill folder name. The description should say what the skill does and when it is useful: agents use it to decide when to make a skill available. Avoid vague descriptions and keyword stuffing. See [the full format guide](docs/01-what-is-an-agent-skill.md).

## Use and install a skill

Skills are available to Claude Code when placed in its skills directories. Invoke one explicitly with `/skill-name` (for example, `/my-review-helper`) or let Claude Code select it when the task matches its description.

### Personal skill (macOS/Linux)

```bash
mkdir -p ~/.claude/skills
cp -R my-review-helper ~/.claude/skills/my-review-helper
```

### Project skill (macOS/Linux)

```bash
mkdir -p .claude/skills
cp -R my-review-helper .claude/skills/my-review-helper
```

### Windows PowerShell

Personal installation:

```powershell
$skills = Join-Path $HOME ".claude\skills"
New-Item -ItemType Directory -Force -Path $skills | Out-Null
Copy-Item -Recurse ".\my-review-helper" (Join-Path $skills "my-review-helper")
```

Project-specific installation:

```powershell
$skills = Join-Path (Get-Location) ".claude\skills"
New-Item -ItemType Directory -Force -Path $skills | Out-Null
Copy-Item -Recurse ".\my-review-helper" (Join-Path $skills "my-review-helper")
```

Restart or refresh Claude Code if needed, then test both an explicit `/skill-name` invocation and a natural-language request that should match the description. Review all skill instructions and scripts before enabling a skill. Installation behavior can vary by Claude Code version; consult its current documentation.

## Build skills that are easy to maintain

- Start with a clear task and write concise, actionable instructions.
- Add longer or optional detail in `references/` and link to it from `SKILL.md`.
- Put illustrative inputs in `examples/`; use `scripts/` for deterministic, narrow helper tasks.
- Explain when to use each supporting file so the agent does not load irrelevant material.
- Test realistic requests, edge cases, and requests outside the skill's scope.

The [advanced template](templates/advanced-skill/) demonstrates references, examples, and a script. Follow [effective instruction guidance](docs/03-write-effective-instructions.md) and [the resource guide](docs/04-add-references-and-scripts.md).

## Distribute through GitHub

Publish a skill folder in a public or private GitHub repository. Include its `SKILL.md`, resources, and a README explaining purpose and installation. Users can clone or download the repository and copy the skill folder into a personal or project skills directory. A GitHub repository is a distribution mechanism, not a guarantee of trust: review and validate the contents before installing. See [Publish on GitHub](docs/06-publish-on-github.md) and the [plugin template](templates/plugin-skill/).

## Templates and examples

| Resource | Purpose |
| --- | --- |
| [`templates/basic-skill/`](templates/basic-skill/) | Minimal, ready-to-customize skill |
| [`templates/advanced-skill/`](templates/advanced-skill/) | Skill with references, examples, and a helper script |
| [`templates/plugin-skill/`](templates/plugin-skill/) | Example Claude Code plugin layout |
| [`examples/skills/code-review/`](examples/skills/code-review/) | Review checklist example |
| [`examples/skills/documentation-generation/`](examples/skills/documentation-generation/) | Documentation workflow example |
| [`examples/skills/sql-security-analysis/`](examples/skills/sql-security-analysis/) | Defensive SQL review example |

## Project layout

```text
.
├── docs/                 # Step-by-step guides
├── examples/skills/      # Self-contained sample skills
├── scripts/              # Create, validate, and package skills
└── templates/            # Basic, advanced, and plugin starting points
```

## Validate and test

`scripts/validate-skill.sh <path>` checks the required file and frontmatter, skill naming and folder consistency, local Markdown links, unsafe absolute paths, symlinks, and common secret/key patterns. It exits non-zero on validation errors. It uses Bash and standard Unix utilities; validation is intentionally lightweight, not a full YAML parser or security audit.

`scripts/package-skill.sh <path> [output-directory]` validates the skill and creates a ZIP archive with the skill folder at the archive root. The `zip` command must be installed. Pull requests and pushes also run the [GitHub Actions validation workflow](.github/workflows/validate-skills.yml), including `bash -n` syntax checks.

For manual testing, install the skill, ask Claude Code for a representative task, and inspect whether it follows the instructions and uses referenced resources correctly. Test a boundary case and a request that should not activate the skill. See [Test a skill locally](docs/05-test-a-skill-locally.md).

## Common mistakes and security

Common problems include missing or malformed frontmatter, a name that differs from its folder, a description that is too vague, a skill that tries to cover unrelated tasks, broken resource links, and instructions that assume unavailable tools. Keep examples and scripts minimal, review their behavior, and avoid unnecessary dependencies.

Treat skills, repositories, references, and user-provided files as untrusted input. Never commit credentials, private keys, private findings, or sensitive data. Do not instruct an agent to expose secrets, bypass authorization, or run destructive commands without review. The validator catches several obvious issues but cannot replace human review, secret scanning, or safe testing. See [Common mistakes](docs/08-common-mistakes.md) and [SECURITY.md](SECURITY.md).

## Roadmap

- Improve validation coverage while keeping the default toolchain small.
- Add more safe, self-contained examples based on community contributions.
- Document compatibility notes as the Agent Skills standard and supported clients evolve.

See [CONTRIBUTING.md](CONTRIBUTING.md) to propose improvements.

## License

This project is licensed under the [Apache License 2.0](LICENSE).

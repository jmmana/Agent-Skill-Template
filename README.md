<div align="center">

<img src="docs/assets/agent-skill-template.svg" alt="Agent Skill Template" width="760">

### The professional blueprint for building reliable Agent Skills.

Create, validate, test, package, and distribute reusable capabilities for Claude Code and compatible AI tools.

<a href="https://github.com/jmmana/Agent-Skill-Template"><img src="https://img.shields.io/github/stars/jmmana/Agent-Skill-Template?style=for-the-badge&logo=github&label=STAR" alt="Stars"></a>
<a href="https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml"><img src="https://img.shields.io/github/actions/workflow/status/jmmana/Agent-Skill-Template/validate-skills.yml?style=for-the-badge&label=VALIDATION" alt="Validation"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-2563EB?style=for-the-badge" alt="Apache-2.0"></a>

<br>

<strong>3 templates</strong> · <strong>automated validation</strong> · <strong>local installation</strong> · <strong>plugin-ready</strong>

<p><a href="#quick-start">Quick start</a> · <a href="#choose-your-path">Templates</a> · <a href="docs/">Documentation</a> · <a href="#contributing">Contributing</a></p>

</div>

---

## The idea

A Skill should not be a mysterious prompt copied into a chat. It should be a small, reviewable, portable package with a clear purpose, predictable instructions, optional references, safe scripts, examples, and a way to validate it before sharing.

**Agent Skill Template** gives you that starting point.

> Copy a template. Define a capability. Validate it. Test it. Install it. Share it.

## From idea to installed capability

```mermaid
flowchart LR
    A[Idea] --> B[SKILL.md]
    B --> C[References]
    C --> D[Validation]
    D --> E[Claude Code]
    E --> F[Package]
    F --> G[GitHub or Plugin]
```

## Why use this repository?

| Without a template | With Agent Skill Template |
|---|---|
| Vague activation conditions | A precise `name` and `description` |
| One giant prompt | Focused instructions plus on-demand references |
| Unreviewed helper scripts | Documented, inspectable, validated resources |
| Manual installation instructions | Repeatable local and project-scoped installation |
| No quality gate | GitHub Actions validation on every pull request |
| A skill that only works for its author | A portable package ready to share |

## Quick start

### 1. Create a skill

```bash
git clone https://github.com/jmmana/Agent-Skill-Template.git
cd Agent-Skill-Template
bash scripts/create-skill.sh sql-review
```

### 2. Edit the generated file

```text
skills/sql-review/SKILL.md
```

### 3. Validate and package it

```bash
bash scripts/validate-skill.sh skills/sql-review
bash scripts/package-skill.sh skills/sql-review dist
```

### 4. Install it in Claude Code

Global installation:

```bash
mkdir -p ~/.claude/skills
cp -R skills/sql-review ~/.claude/skills/
```

Project installation:

```bash
mkdir -p .claude/skills
cp -R skills/sql-review .claude/skills/
```

Start Claude Code, run `/skills`, and invoke the skill with `/sql-review`.

Windows PowerShell:

```powershell
New-Item -ItemType Directory -Force "$HOME/.claude/skills"
Copy-Item -Recurse "skills/sql-review" "$HOME/.claude/skills/sql-review"
```

## Choose your path

| Template | Use it when | Includes |
|---|---|---|
| **Basic** | You need one focused workflow | `SKILL.md` |
| **Advanced** | You need domain knowledge or automation | References, examples, scripts |
| **Plugin** | You want to distribute a namespaced extension | Plugin metadata and skills |

```mermaid
flowchart TB
    R[Your idea] --> Q{How complex?}
    Q -->|Focused| B[Basic template]
    Q -->|Workflow + resources| A[Advanced template]
    Q -->|Distributed extension| P[Plugin template]
```

## The contract: `SKILL.md`

Every skill starts with YAML frontmatter followed by instructions:

```markdown
---
name: my-skill
description: >
  Explain what this skill does and precisely when Claude should use it.
---

# My Skill

## Purpose

Describe the outcome this skill provides.

## Workflow

1. Inspect the relevant context.
2. Follow the procedure.
3. Validate the result.
4. Report assumptions and risks.

## Safety rules

- Never expose secrets.
- Do not modify unrelated files.
- Ask before destructive or irreversible actions.

## Output

Describe the expected response or artifact.
```

The `description` is not decoration: it helps Claude determine when the skill is relevant. Use lowercase kebab-case names and keep the workflow explicit.

## What is included?

```mermaid
flowchart TB
    T[templates/] --> B[basic-skill]
    T --> A[advanced-skill]
    T --> P[plugin-skill]
    S[scripts/] --> C[create]
    S --> V[validate]
    S --> Z[package]
    D[docs/] --> G[Guides]
    W[GitHub Actions] --> V
```

- **Generator:** creates a new skill skeleton.
- **Validator:** checks frontmatter, naming, paths, references, and obvious secrets.
- **Packager:** creates a distributable ZIP archive.
- **Examples:** demonstrate basic, advanced, plugin, code-review, documentation, and SQL-security patterns.
- **CI:** validates templates on pushes and pull requests.
- **Guides:** explain design, testing, installation, publication, and common mistakes.

## Quality gates

Before publishing a skill:

- [ ] The name is lowercase kebab-case.
- [ ] The description says when the skill should activate.
- [ ] Instructions are ordered and testable.
- [ ] References and scripts use relative paths.
- [ ] Destructive operations require confirmation.
- [ ] No credentials, private data, or unverifiable claims are included.
- [ ] The validator passes.
- [ ] A realistic request was tested locally.
- [ ] The README explains installation and usage.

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

Skills can contain executable guidance. Review every script before running it, never commit credentials, avoid broad filesystem operations, and require human confirmation before irreversible actions. Read [SECURITY.md](SECURITY.md).

## Roadmap

| Phase | Outcome |
|---|---|
| Foundation | Templates, documentation, scripts, and CI |
| Evaluation | Fixtures and repeatable skill-quality checks |
| Distribution | Plugin marketplace guidance and release packaging |
| Ecosystem | More examples and community-contributed templates |

## Contributing

Improvements to portability, clarity, safety, validation, and examples are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md), create a focused branch, run the validator, and open a pull request.

## License

[Apache License 2.0](LICENSE).

<div align="center">

Built by [Juan Manuel Castillo Pinto](https://github.com/jmmana) · [WarlockCode](https://warlockcode.com)

</div>

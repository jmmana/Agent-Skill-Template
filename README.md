<div align="center">

<img src="docs/assets/agent-skill-template.svg" alt="Agent Skill Template" width="760">

### The professional blueprint for building reliable Agent Skills.

Create, validate, test, package, and distribute reusable capabilities for Claude Code and compatible AI tools.

<a href="https://github.com/jmmana/Agent-Skill-Template"><img src="https://img.shields.io/github/stars/jmmana/Agent-Skill-Template?style=for-the-badge&logo=github&label=STAR" alt="Stars"></a>
<a href="https://github.com/jmmana/Agent-Skill-Template/actions/workflows/validate-skills.yml"><img src="https://img.shields.io/github/actions/workflow/status/jmmana/Agent-Skill-Template/validate-skills.yml?style=for-the-badge&label=VALIDATION" alt="Validation"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-2563EB?style=for-the-badge" alt="Apache-2.0"></a>

<br><strong>3 templates</strong> · <strong>automated validation</strong> · <strong>local installation</strong> · <strong>plugin-ready</strong>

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
| Vague activation conditions | Precise `name` and `description` |
| One giant prompt | Focused instructions plus on-demand references |
| Unreviewed helper scripts | Documented and inspectable resources |
| Manual installation | Repeatable local and project-scoped installation |
| No quality gate | GitHub Actions validation on every pull request |

## Quick start

```bash
git clone https://github.com/jmmana/Agent-Skill-Template.git
cd Agent-Skill-Template
bash scripts/create-skill.sh sql-review
bash scripts/validate-skill.sh skills/sql-review
bash scripts/package-skill.sh skills/sql-review dist
```

Install globally:

```bash
mkdir -p ~/.claude/skills
cp -R skills/sql-review ~/.claude/skills/
```

Start Claude Code, run `/skills`, and invoke `/sql-review`.

For one repository only, use `.claude/skills/sql-review/SKILL.md`.

Windows PowerShell:

```powershell
New-Item -ItemType Directory -Force "$HOME/.claude/skills"
Copy-Item -Recurse "skills/sql-review" "$HOME/.claude/skills/sql-review"
```

## Choose your path

| Template | Use it when | Includes |
|---|---|---|
| **Basic** | One focused workflow | `SKILL.md` |
| **Advanced** | Workflow plus domain resources | References, examples, scripts |
| **Plugin** | A distributable extension | Plugin metadata and namespaced skills |

```mermaid
flowchart TB
    I[Your idea] --> Q{Complexity}
    Q -->|Focused| B[Basic]
    Q -->|Resources| A[Advanced]
    Q -->|Distribution| P[Plugin]
```

## The contract: `SKILL.md`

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

1. Inspect relevant context.
2. Follow the procedure.
3. Validate the result.
4. Report assumptions and risks.

## Safety rules

- Never expose secrets.
- Do not modify unrelated files.
- Ask before destructive actions.

## Output

Describe the expected response or artifact.
```

The `description` helps Claude determine when the skill is relevant. Use lowercase kebab-case names and explicit workflows.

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
- **Examples:** demonstrate basic, advanced, and plugin patterns.
- **CI:** validates templates on pushes and pull requests.
- **Guides:** cover design, testing, installation, publication, and mistakes.

## Quality gates

- [ ] Lowercase kebab-case name.
- [ ] Description says when the skill should activate.
- [ ] Instructions are ordered and testable.
- [ ] Relative paths for resources.
- [ ] Confirmation before destructive actions.
- [ ] No credentials or private data.
- [ ] Validator passes.
- [ ] Tested with a realistic request.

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

Review every script before running it, never commit credentials, avoid broad filesystem operations, and require human confirmation before irreversible actions. Read [SECURITY.md](SECURITY.md).

## Roadmap

| Phase | Outcome |
|---|---|
| Foundation | Templates, documentation, scripts, and CI |
| Evaluation | Repeatable skill-quality checks |
| Distribution | Plugin and release guidance |
| Ecosystem | Community-contributed templates |

## Contributing

Improvements to portability, clarity, safety, validation, and examples are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md), run the validator, and open a focused pull request.

## License

[Apache License 2.0](LICENSE).

<div align="center">Built by <a href="https://github.com/jmmana">Juan Manuel Castillo Pinto</a> · <a href="https://warlockcode.com">WarlockCode</a></div>

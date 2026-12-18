# 2. Create your first skill

## 1. Choose a focused task

Pick a repeatable task with a clear outcome. Write down what the agent should do, what information it needs, and when it should ask questions.

## 2. Generate a starter directory

From the repository root, run:

```bash
./scripts/create-skill.sh release-notes
```

The script creates `release-notes/` with `SKILL.md`, `README.md`, `references/`, `scripts/`, and `examples/`. Names must be lowercase kebab-case, start and end with a letter or number, and contain no more than 64 characters. Existing directories are never overwritten.

## 3. Write metadata and instructions

Edit `release-notes/SKILL.md`. Add valid YAML frontmatter with a matching `name` and a clear `description`, then write concise, actionable steps. The description helps an agent decide whether the skill is relevant.

## 4. Validate

```bash
./scripts/validate-skill.sh release-notes
```

Resolve each reported error. The validator checks required metadata, folder/name consistency, Markdown local links, absolute paths, symlinks, and common secret patterns. It is not a full YAML parser or security review.

## 5. Install and test

Copy the folder to `~/.claude/skills/release-notes/` for personal use or `.claude/skills/release-notes/` for a project. Invoke `/release-notes` in Claude Code and test both an ordinary case and a boundary case. Read [Test a skill locally](05-test-a-skill-locally.md).

## 6. Share

Document installation, review the entire folder, and publish it in a GitHub repository when ready. See [Publish on GitHub](06-publish-on-github.md).

# 6. Publish on GitHub

GitHub is a convenient way to version and distribute skills. A published skill is code and instructions from its maintainers; users should review it before installation.

## Prepare the skill

- Keep the skill in its own clearly named folder with `SKILL.md`.
- Include the required frontmatter and supporting resources.
- Add a README with purpose, prerequisites, installation, and usage.
- Validate the skill and review every instruction, link, and script.
- Remove credentials, private findings, personal data, and unneeded files.

## Publish and install

Create a repository, commit the skill folder, and push it using your normal GitHub workflow. Provide the repository URL and the exact folder path to users. Users can clone the repository or download its source, inspect the skill, and copy the folder into `~/.claude/skills/<skill-name>/` or a project's `.claude/skills/<skill-name>/`.

For multiple skills, explain each folder and install only the skill the user intends to use. For plugin packaging, follow [Create a plugin](07-create-a-plugin.md) and verify the current Claude Code plugin requirements.

## Maintenance

Use pull requests to review changes, run the repository validation workflow, and document important changes in a changelog. Pin or inspect third-party resources and dependencies when applicable. Do not imply that GitHub hosting alone makes a skill trustworthy or compatible with every agent.

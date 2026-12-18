# Contributing

Thank you for helping improve this educational toolkit. Contributions should keep examples understandable, safe, and dependency-light.

## Before opening a pull request

1. Open an issue or discussion for substantial changes so the scope can be agreed.
2. Keep changes focused and explain the user need.
3. For each skill, use lowercase kebab-case and ensure the folder name matches its frontmatter `name`.
4. Run `bash -n` on changed shell scripts and run `./scripts/validate-skill.sh <skill-folder>` for each changed skill.
5. Review all added instructions and scripts for unsafe behavior, unsupported claims, secrets, and private data.
6. Update documentation when behavior or usage changes.

Pull requests should describe the change, testing performed, and any limitations. The GitHub Actions workflow validates skills under `templates/` and `examples/skills/`.

## Scope and style

Prefer Bash and standard Unix utilities for scripts. Avoid adding dependencies unless they are necessary. Keep examples self-contained and label illustrative content. Do not submit credentials, private findings, or real sensitive data.

Contributions are subject to the [Code of Conduct](CODE_OF_CONDUCT.md) and [Apache-2.0 license](LICENSE).

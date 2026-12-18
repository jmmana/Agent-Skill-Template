# 7. Create a plugin

A plugin can bundle one or more skills with plugin metadata and other supported extensions. This repository's `templates/plugin-skill/` demonstrates a small layout:

```text
plugin-skill/
├── .claude-plugin/
│   └── plugin.json
└── skills/
    └── example-skill/
        └── SKILL.md
```

The included metadata and skill are educational examples. Plugin requirements can change; consult the current Claude Code plugin documentation before relying on a field, installing, or publishing.

## Adapt the template

1. Choose a plugin name and update `.claude-plugin/plugin.json`.
2. Replace or add skills under `skills/`, giving each skill a matching folder and frontmatter name.
3. Add a README describing purpose and installation.
4. Validate each `SKILL.md`, inspect all files, and test the plugin using the client’s documented local workflow.
5. Review the complete package before distributing it.

Keep plugins minimal, disclose scripts and dependencies, and do not include credentials or private data. A plugin expands what users install, so treat it like any other executable or instructional software supply chain.

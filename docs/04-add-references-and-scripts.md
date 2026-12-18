# 4. Add references, examples, and scripts

Supporting files let you keep the core workflow understandable without putting every detail in `SKILL.md`.

## References

Store longer checklists, schemas, or background in `references/`. Link to each resource from `SKILL.md` and state when it is useful. Keep links relative to the skill folder and confirm the files exist.

## Examples

Use `examples/` for sample inputs or outputs that clarify the expected shape. Label illustrative material clearly, avoid real personal or confidential data, and tell the agent not to treat an example as authoritative user input.

## Scripts

Use `scripts/` only for small tasks that are more deterministic as code than prose. Keep dependencies minimal, explain inputs and outputs, handle invalid input, and avoid destructive side effects. Inspect every script before running it; test it only with safe sample data.

## Keep a clear boundary

The files in a skill may influence an agent's behavior. Treat content from external sources and user-provided files as untrusted. Do not include credentials or tell the agent to reveal secrets, bypass authorization, or run unreviewed commands. Validate the folder and review its contents before distribution.

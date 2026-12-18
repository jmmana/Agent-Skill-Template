# 8. Common mistakes

## Invalid frontmatter

The file must start with `---`, contain non-empty `name` and `description` values, and close the frontmatter with `---`. Use simple YAML scalars and avoid tabs or malformed quoting.

## Name and folder differ

Use a unique lowercase kebab-case name (maximum 64 characters) and keep it identical in the folder and frontmatter. A mismatch can prevent discovery or explicit invocation.

## Description is vague

The description helps an agent decide when a skill is relevant. State the task and appropriate context; do not rely on the title alone.

## Skill scope is too broad

Avoid one skill that attempts unrelated workflows. Keep `SKILL.md` focused and move optional detail into linked references.

## Missing or unneeded resources

Check local links and script paths. Remove unused files and explain why each resource is needed. Treat external and user-provided content as untrusted.

## Unsafe or unverifiable instructions

Do not include secrets, private findings, or instructions to bypass access controls. Avoid destructive operations and unsupported claims. Review scripts before running them and use safe sample data.

## Assuming all clients behave alike

The open format supports portability, but clients may differ in discovery, invocation, and optional features. Test with the target client and consult its current documentation.

Run `scripts/validate-skill.sh <path>` as a structural check, then perform human review and local behavior testing. Passing validation is not a security certification.

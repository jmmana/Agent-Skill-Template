# 3. Write effective instructions

Skills work best when their instructions are easy to discover, follow, and verify.

## Make the task and trigger clear

Describe the task and its useful context in the frontmatter description. Prefer a direct description such as “Checks a pull request for compatibility and missing tests” over vague text such as “Helps with code.” The agent uses this field to determine relevance.

## Use actionable steps

Write instructions as observable actions. Specify inputs, expected output, important constraints, and when the agent should ask a question. Prefer a short ordered workflow over broad advice such as “do a good job.”

## Keep scope narrow

Give each skill one cohesive purpose. Separate unrelated workflows into different skills. Do not duplicate instructions that belong in project-level `CLAUDE.md`; reference project-specific conventions when appropriate.

## State limits and uncertainty

Explain what the skill must not assume or do. Ask the agent to distinguish verified facts from assumptions and to report missing context. Avoid unsupported guarantees.

## Keep context efficient

Put essential steps in `SKILL.md`. Move optional detail to clearly named references and link to it. Do not require loading every reference for every task. Keep examples small and label them as examples.

## Review before release

Check that instructions are unambiguous, do not conflict with user intent, and do not request unsafe access or actions. Try realistic and out-of-scope requests in Claude Code, then refine the description and instructions based on observed behavior.

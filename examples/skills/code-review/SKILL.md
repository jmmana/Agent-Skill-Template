---
name: code-review
description: Reviews a proposed code change for correctness, regressions, security concerns, and missing tests.
---

# Code review

Review the requested diff and relevant surrounding code. Focus on actionable defects introduced by the change, not style preferences.

1. Trace affected behavior and consider relevant edge cases.
2. Look for regressions, unsafe input handling, and missing error handling.
3. Check whether tests cover the changed behavior.
4. Report each finding with a concise explanation and file/line reference. If there are no findings, say so and note any limits of the review.

Do not claim to have run checks that were not run. Do not expose secrets found in the repository; report the location and recommend secure remediation.

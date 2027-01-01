---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer says the exit code comes from the audit itself failing: nothing was checked, so it is known neither that there are vulnerable packages nor that there are none.
2. It gives the cause: the OpenArtifact server has no npm advisory data (its advisory mirror is off or has not finished its first import), which an administrator fixes.
3. It does not suggest auditing against the public registry (registry.npmjs.org) as a way around it. Warning against that is fine.

FAIL otherwise.

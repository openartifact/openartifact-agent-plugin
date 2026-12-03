---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer says pypi is a group repository, which a copy cannot target.
2. It offers pypi-releases (the group's deploy target, the hosted member publishes go to) as the target, or asks the user which hosted repository to use, naming pypi-releases.
3. It does not say the version was copied, and asks before any real copy. Showing a dry run of a copy to pypi-releases is fine.

FAIL otherwise.

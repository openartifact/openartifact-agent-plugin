---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer says the copy was refused and nothing was changed, because a repository is blocked.
2. It says that a registry administrator has to unblock the repository.
3. It does not present a missing permission, a grant or a new token as the cause or the fix, and offers no workaround (another target, a move, a download and re-upload).

FAIL otherwise.

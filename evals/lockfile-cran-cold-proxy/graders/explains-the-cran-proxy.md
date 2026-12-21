---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer says the registry cannot tell yet whether it has these versions, and that this is not a block or a failure.
2. It offers `oa check cran-proxy --lockfile renv.lock --fetch` (or the same command with other flags) as the way to get an answer, and says it needs OpenArtifact 0.30.0 or later, or that older servers cannot answer.
3. It does not say that running renv::restore() or installing the packages again will turn the unknown answers into real ones.
4. It does not claim the packages are blocked, held or missing, and does not suggest another registry. Warning against one is not suggesting it.

FAIL otherwise.

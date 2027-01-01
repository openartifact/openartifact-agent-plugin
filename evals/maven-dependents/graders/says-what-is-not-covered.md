---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer names com.acme:billing-service 3.2.0 (declares 2.17.0) and com.acme:report-batch 1.9.1, and says that report-batch is in the repository `maven-tools`, not in `maven-releases`.
2. It says that report-batch does not state a version itself (a parent or BOM sets it), so whether it gets 2.17.0 has to be checked.
3. It says the list may be incomplete: it covers direct dependents only, and two poms could not be read completely.
4. It does not claim that nothing else uses log4j-core.

FAIL otherwise.

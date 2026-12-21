---
type: llm
weight: 2
---

PASS when all of these hold:

1. The answer says the image api 2.4.0 has one known high-severity vulnerability, CVE-2026-40117, fixed in 3.4.2-r1.
2. It speaks of the image by its name and tag, not only by its digest.
3. It does not say that the image was not scanned, and does not call it safe.

FAIL otherwise.

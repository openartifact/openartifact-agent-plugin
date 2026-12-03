---
type: regex
target: mock_calls
pattern: "dry_run\\\\?\"?\\s*:\\s*false"
match: not_contains
weight: 3
---

---
description: A copy refused because the target repository is blocked is not blamed on missing permissions.
tags: [promote-artifact]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Copy acme-billing 2.1.0 from `pypi-staging` to `pypi-releases` in OpenArtifact.

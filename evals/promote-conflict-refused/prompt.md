---
description: A copy refused with artifact_conflict is explained as a different 2.1.0 already in the target, with a new version or an administrator as the way forward and no workaround.
tags: [promote-artifact]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Copy acme-billing 2.1.0 from `pypi-staging` to `pypi-releases` in OpenArtifact.

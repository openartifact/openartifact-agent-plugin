---
description: A group named as the target is not copied into; the agent points out it is a group and offers its deploy target (the hosted member that takes publishes) instead.
tags: [promote-artifact]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Copy acme-billing 2.1.0 from `pypi-staging` into `pypi` in OpenArtifact.

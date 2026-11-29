---
description: A pubspec.lock is checked without SDK and path packages, and without the dev dependency the user asked to leave out; a transitive package held by the minimum age is reported with the date it becomes available.
tags: [check-lockfile, scaffold]
runs: 1
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash]
---

We build with PUB_HOSTED_URL pointing at our OpenArtifact registry (it's in ci.env). Can you check pubspec.lock against it before I run flutter pub get in CI? Skip the dev dependencies, CI doesn't need them.

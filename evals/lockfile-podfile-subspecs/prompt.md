---
description: A Podfile.lock is checked with each pod once (subspecs fold into their pod), without the path pod and the pod from trunk, and a quarantined pod is traced to the Podfile entry that pulls it in.
tags: [check-lockfile, scaffold]
runs: 1
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash]
---

Our iOS app pulls pods through the OpenArtifact CocoaPods proxy. Before I run pod install on the build machine, check Podfile.lock against the registry and tell me what to do about anything it won't serve.

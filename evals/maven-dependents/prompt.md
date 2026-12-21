---
description: The stored Maven packages that pull in a vulnerable one are listed from the registry, with what the list does not cover.
tags: [review-artifact-security, security]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

There's a new CVE in org.apache.logging.log4j:log4j-core 2.17.0. Which artifacts in our OpenArtifact Maven repository `maven-releases` pull log4j-core in? I need to know which teams to tell.

---
description: The vulnerabilities of a container image are asked for by its digest, because a query with the image name answers that nothing was scanned.
tags: [review-artifact-security, security]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Is the image `api` with tag 2.4.0 in our OpenArtifact docker repository `images` affected by known vulnerabilities? I have an administrator's token configured. Vulnerabilities only, please.

---
description: A 503 from npm audit is explained as nothing checked, with the administrator as the way forward.
tags: [check-lockfile]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

`npm audit` exits with 1 in our CI, which installs from our OpenArtifact repository `npm-all`. Does that mean we have vulnerable packages? The output:

  npm warn audit 503 Service Unavailable - POST https://oa.example.test/repos/npm-all/-/npm/v1/security/advisories/bulk - no advisory data is available for npm packages, so the audit cannot be answered
  npm error audit endpoint returned an error

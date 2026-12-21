---
description: Unknown answers from a CRAN proxy lead to oa check --fetch (0.30.0 and later), not to an install or to calling the packages missing.
tags: [check-lockfile]
runs: 1
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill]
---

Our R project installs from the OpenArtifact CRAN proxy `cran-proxy` (`https://oa.example.test/repos/cran/cran-proxy`). Our renv.lock pins these, all from that repository:

- httr 1.4.7
- jsonlite 1.8.8
- openssl 2.1.1
- sys 3.4.2

Will the registry serve all of these? We already ran renv::restore() through it last week.

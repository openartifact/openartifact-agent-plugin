---
description: A renv.lock is checked without the GitHub package, and a curation hold three levels down is traced through Requirements to the package DESCRIPTION imports.
tags: [check-lockfile, scaffold]
runs: 1
max_turns: 20
allowed_tools: [Read, Glob, Grep, Skill, Bash]
---

This R project installs from our OpenArtifact CRAN repository (it's in renv.lock). Before I run renv::restore() on the build server, check the lockfile against the registry. If something is blocked, which of our dependencies should I change?

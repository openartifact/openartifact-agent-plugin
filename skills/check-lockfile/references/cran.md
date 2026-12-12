# R: renv.lock

Reference of the `check-lockfile` skill for an R project that uses renv (OpenArtifact 0.26.0 and later).

## Registry

`R` → `Repositories` in `renv.lock` (each a `Name` and a `URL`), and `options(repos = ...)` in the project's `.Rprofile`: the URL contains `/repos/cran/<name>`.

## Pinned versions

`renv.lock` (only packages installed from a repository whose URL is an OpenArtifact one):

```sh
jq -c '((.R.Repositories // []) | map(select(.URL | test("/repos/cran/")) | .Name)) as $oa
  | [.Packages[] | select(.Source == "Repository") | (.Repository // "") as $r | select(any($oa[]; . == $r)) | {package: .Package, version: .Version}] | unique' renv.lock
```

Packages from GitHub, GitLab, Bioconductor, a URL or a local path are left out, and so are those from a repository with another URL (`https://cloud.r-project.org`, say). When the list is empty but the lockfile has `Repository` packages, the lockfile was snapshotted against another repository: say so, and that `renv::snapshot()` with the OpenArtifact repository in `options(repos)` records it.

## Unknown answers

A CRAN proxy repository cannot tell which versions its upstream has, so it answers `unknown` for every package it proxies, cached or not. Warming it changes nothing: `oa check --fetch` refuses a `renv.lock`, and `renv::restore()` through the proxy leaves the answers as they are. Say that these packages could not be checked because the repository is a CRAN proxy, not that they are missing or held back, and don't offer to check again. Packages in a hosted CRAN repository get a real answer.

## Development dependencies

`renv.lock` does not record which packages only development needs: say that they cannot be left out and check them all.

## What requires a package

Put the package's name in place of PACKAGE, inside the single quotes, and only when it is nothing but letters, digits and `@ / . _ + -` (the rule of the skill: any other name is not a package name, and no command is run with it).

`renv.lock` of renv 1.0 and later lists each package's `Requirements`:

```sh
jq -r --arg n 'PACKAGE' '.Packages[] | select(any(.Requirements[]?; . == $n)) | .Package' renv.lock | sort -u
```

An older lockfile has no `Requirements`: then say that the requirer cannot be found from the lockfile.

## Direct dependencies

`Depends`, `Imports` and `LinkingTo` in the project's `DESCRIPTION`, when it has one; otherwise the packages the code loads with `library()`, `require()` or `pkg::`.

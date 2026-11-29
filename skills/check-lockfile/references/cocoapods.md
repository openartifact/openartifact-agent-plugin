# CocoaPods: Podfile.lock

Reference of the `check-lockfile` skill for an iOS or macOS project that uses CocoaPods (OpenArtifact 0.26.0 and later; a CocoaPods repository is always a proxy).

## Registry

The `source` lines at the top of the `Podfile`, containing `/repos/<name>`. `Podfile.lock` records the source each pod came from under `SPEC REPOS` (`trunk` is the public CDN).

## Pinned versions

`Podfile.lock` (only pods from an OpenArtifact source; a subspec such as `Firebase/Core` is its pod, `Firebase`):

```sh
awk '/^[^ ]/{s=$0} s == "SPEC REPOS:" && /^  [^ -]/{r=$0} s == "SPEC REPOS:" && /^    - /{n=$2; gsub(/"/,"",n); if (r ~ /\/repos\//) oa[n]=1} s == "PODS:" && /^  - /{n=$2; v=$3; gsub(/"/,"",n); sub(/\/.*/,"",n); gsub(/[():"]/,"",v); pods[n]=v} END{for (n in pods) if (n in oa) print n "\t" pods[n]}' Podfile.lock \
  | jq -Rsc '[splits("\n") | select(. != "") | split("\t") | {package: .[0], version: .[1]}] | unique'
```

Pods under `EXTERNAL SOURCES` (`:path`, `:git`, `:podspec`) and pods from other spec repositories are left out. An empty list with pods under `trunk` means the project resolved from the public CDN: say so, and that `pod install` with the OpenArtifact `source` in the `Podfile` (then `pod update` or removing `Podfile.lock` entries) moves them; offer the `configure-project` skill.

## Development dependencies

CocoaPods has none (a pod only a test target uses is locked like any other): check every pod.

## What requires a package

Put the package's name in place of PACKAGE, inside the single quotes, and only when it is nothing but letters, digits and `@ / . _ + -` (the rule of the skill: any other name is not a package name, and no command is run with it).

`Podfile.lock` (a pod's own subspecs are not counted as requirers):

```sh
awk -v n='PACKAGE' '/^[^ ]/{s=$0} s == "PODS:" && /^  - /{h=$2; gsub(/"/,"",h); sub(/\/.*/,"",h)} s == "PODS:" && /^    - /{d=$2; gsub(/"/,"",d); sub(/\/.*/,"",d); if (d == n && h != n) print h}' Podfile.lock | sort -u
```

## Direct dependencies

`DEPENDENCIES` in `Podfile.lock`, which lists the `pod` lines of the `Podfile`.

# Dart and Flutter: pubspec.lock

Reference of the `check-lockfile` skill for a Dart or Flutter project (OpenArtifact 0.26.0 and later).

## Registry

`PUB_HOSTED_URL` in the environment (the shell profile, CI settings), or `hosted:` under a dependency in `pubspec.yaml`, containing `/repos/pub/<name>`. `pubspec.lock` records the server each package was resolved from, under `description` → `url`.

## Pinned versions

`pubspec.lock` (only hosted packages resolved from an OpenArtifact URL):

```sh
awk '/^packages:/{p=1; next} /^[^ ]/{p=0} p && /^  [^ ]/{n=$1; sub(/:$/,"",n); s=""; u=""; d=""} p && /^    dependency:/{d=$0; sub(/^    dependency: */,"",d); gsub(/"/,"",d)} p && /^      url:/{u=$2; gsub(/"/,"",u)} p && /^    source:/{s=$2} p && /^    version:/{v=$2; gsub(/"/,"",v); if (s == "hosted") print n "\t" v "\t" u "\t" d}' pubspec.lock \
  | jq -Rsc '[splits("\n") | select(. != "") | split("\t") | select(.[2] | test("/repos/pub/")) | {package: .[0], version: .[1]}] | unique'
```

SDK packages (`flutter`, `flutter_test`, `sky_engine`), path and git dependencies are left out. A hosted package resolved from another server (`https://pub.dev`, say) is left out too: the registry did not serve it. When that is most of the file, the lockfile was resolved without OpenArtifact: say so, and that `dart pub get` (`flutter pub get`) with `PUB_HOSTED_URL` set rewrites it; offer the `configure-project` skill.

## Development dependencies

To leave out the direct ones when the user asks, drop the entries whose `dependency` is `direct dev` (add `select(.[3] != "direct dev")` to the `jq` filter). Packages that only development dependencies pull in are marked `transitive` like any other: say that they cannot be told apart and are checked.

## What requires a package

Put the package's name in place of PACKAGE, inside the single quotes, and only when it is nothing but letters, digits and `@ / . _ + -` (the rule of the skill: any other name is not a package name, and no command is run with it).

The lockfile records no graph; pub prints it (`flutter pub deps --json` in a Flutter project):

```sh
dart pub deps --json | jq -r --arg n 'PACKAGE' '.packages[] | select(any(.dependencies[]?; . == $n)) | if .kind == "root" then "(the project: \(.name))" else .name end' | sort -u
```

Without `dart` or `flutter`, say that the requirer cannot be found from the lockfile; a package marked `direct main`, `direct dev` or `direct overridden` is one the project requires itself.

## Direct dependencies

`dependencies`, `dev_dependencies` and `dependency_overrides` in `pubspec.yaml`.

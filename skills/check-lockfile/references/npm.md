# npm, pnpm and Yarn: package-lock.json, npm-shrinkwrap.json, pnpm-lock.yaml, yarn.lock

Reference of the `check-lockfile` skill for a JavaScript project. Use the command of the lockfile the project has.

## Registry

`registry` in `.npmrc` (npm, pnpm, Yarn 1) or `npmRegistryServer` in `.yarnrc.yml` (Yarn 2 and later), containing `/repos/<name>`.

## Pinned versions

`package-lock.json` or `npm-shrinkwrap.json` (lockfileVersion 2 or 3):

```sh
jq -c '[(.packages // {}) | to_entries[]
  | select(.key | contains("node_modules/"))
  | select((.value.link // false) | not) | select((.value.inBundle // false) | not)
  | select((.value.version // "") | test("^[^:/]+$"))
  | select((.value.resolved // "https://") | test("^https?://"))
  | {package: (.value.name // (.key | split("node_modules/") | last)), version: .value.version}] | unique' package-lock.json
```

`pnpm-lock.yaml` (`lockfileVersion` 6.0 or 9.0, pnpm 8 and later):

```sh
python3 - <<'PYTHON'
import sys
# Never import from the project: a json.py or yaml.py there would run.
sys.path[:] = [p for p in sys.path if p not in ("", ".")]
import json
import re
import yaml

with open("pnpm-lock.yaml", encoding="utf-8") as source:
    # pnpm can write two documents: its own and the config packages, then the
    # project's. The second may be empty.
    first, *rest = yaml.safe_load_all(source)
packages = set()
for lock in [first, *(document for document in rest if document is not None)]:
    for key in (lock.get("packages") or {}):
        # v6 has a leading slash; v9 has none. Ignore peer-context suffixes.
        key = key.lstrip("/").split("(", 1)[0]
        match = re.fullmatch(r"(@[^@/\s]+/)?([^@/\s]+)@([^:/\s]+)", key)
        if match:
            packages.add(((match[1] or "") + match[2], match[3]))
print(json.dumps([{"package": name, "version": version}
                  for name, version in sorted(packages)]))
PYTHON
```

`yarn.lock` of Yarn 2 and later (it starts with `__metadata:`):

```sh
sed -nE 's/^  resolution: "(.+)"$/\1/p' yarn.lock \
  | jq -Rsc '[splits("\n") | capture("^(?<package>(@[^@/]+/)?[^@/]+)@npm:(?<version>[^:/]+)(::.*)?$") | {package, version}] | unique'
```

`yarn.lock` of Yarn 1 (it starts with `# yarn lockfile v1`):

```sh
awk '/^[^ #].*:$/{d=$0; sub(/:$/,"",d); sub(/, .*/,"",d); gsub(/"/,"",d); next} /^  version /{v=$2; gsub(/"/,"",v); print d "\t" v}' yarn.lock \
  | jq -Rsc '[splits("\n") | select(. != "") | split("\t") | .[1] as $v
      | (.[0] | capture("^(?<n>(@[^@/]+/)?[^@/]+)@(?<r>.*)$"))
      | (if (.r | startswith("npm:")) then (.r[4:] | capture("^(?<n>(@[^@/]+/)?[^@/]+)@(?<r>.*)$")) else . end)
      | select((.r | test("[:/]") | not) and ($v | test("^[^:/]+$"))) | {package: .n, version: $v}] | unique'
```

The pnpm command requires Python 3 and PyYAML and uses its safe YAML loader. If unavailable, use the configured `oa check` CLI or parse the file manually, preserving YAML quoting and escapes. A failed parser means the check is incomplete.

Links, bundled packages, workspace folders and git or file dependencies are left out. An npm lockfile without a `packages` map (lockfileVersion 1) has no command: read it and build the same list by hand, with the same rules. A `pnpm-lock.yaml` of `lockfileVersion` 5.x (pnpm 7) gives an empty list: use `oa check` for it (see the skill).

## Development dependencies

npm: to leave them out when the user asks, drop the entries with `"dev": true`. pnpm: use `oa check --no-dev`. `yarn.lock` does not record which dependencies are development-only: say that they cannot be left out and check them all.

## What requires a package

Put the package's name in place of PACKAGE, inside the single quotes, and only when it is nothing but letters, digits and `@ / . _ + -` (the rule of the skill: any other name is not a package name, and no command is run with it).

`package-lock.json` (an aliased package is listed under its folder name, so also try that):

```sh
jq -r --arg n 'PACKAGE' '[.packages // {} | to_entries[] | select(.key | contains("node_modules/"))
  | select(((.value.dependencies // {}) + (.value.optionalDependencies // {}) + (.value.peerDependencies // {})) | has($n))
  | (.value.name // (.key | split("node_modules/") | last))] | unique | join(", ")' package-lock.json
```

`pnpm-lock.yaml` (a requirer `.` or another importer path is the project itself):

```sh
tr -d "'\"" < pnpm-lock.yaml | awk -v n='PACKAGE' '/^  [^ ]/{h=$1} /^      [^ ]/{k=$1; sub(/:$/,"",k); if (k==n) print h}' | sort -u
```

`yarn.lock`, either version (a requirer `…@workspace:` is the project itself; Yarn 1 does not record peer dependencies):

```sh
tr -d '"' < yarn.lock | awk -v n='PACKAGE' '/^[^ #]/{h=$0} /^    [^ ]/{k=$1; sub(/:$/,"",k); if (k==n) print h}' | sort -u
```

## Direct dependencies

`dependencies` and `devDependencies` of `package.json`.

## npm audit

From OpenArtifact 0.34.0, `npm audit` (npm 7 and later) and `pnpm audit` (pnpm 11 and later) work through a hosted, proxy or group npm repository, with read access. The server answers from its own advisory mirror, the one `check_dependencies` uses with `vulnerabilities: true`.

**npm exits with 1 both when it finds vulnerabilities and when the audit fails.** Read the output: `audit endpoint returned an error` means that nothing was checked. Never report that as clean, or as a finding.

| Error | What it means | What the user can do |
|---|---|---|
| `503`, `no advisory data is available for npm packages` | the server's advisory mirror is off, or its first npm import has not finished | an administrator turns the mirror on, with npm among its ecosystems, or waits for the import |
| `503`, `member authorization unavailable` | the server could not check access to a group's members | try again in a moment |
| `502` | the repository forwards audits to its upstream registry, which did not answer | try again later |
| `413` | the project has more packages or versions than one audit may ask about | use `check_dependencies` in parts |
| any error for `/-/npm/v1/security/audits` or `.../audits/quick` | OpenArtifact does not serve this older address. npm 6 and pnpm 10 and earlier know no other. npm 7 to 10 try it only after the current address failed, so the real cause is not shown | npm 6 or old pnpm: upgrade the client. npm 7 to 10: call `check_dependencies` with `vulnerabilities: true`; `unavailable` means that the server has no advisory data (the first row) |
| `404` or `403` for `/-/npm/v1/security/advisories/bulk` | the server may be older than 0.34.0, or the repository's name or the token's access is wrong | check the repository with `get_repository`; if it answers, the server is probably too old |

- **A repository can forward audits** to its upstream while the mirror has no data. Packages that the team hosts itself are then not asked about, so no finding for them is not a clean result.
- **Before you suggest the fixed version,** check it with the `check-dependency` skill: the registry may hold it back. Do not run `npm audit fix` unasked: it changes the lockfile.
- **Never audit against the public registry instead** (`--registry=https://registry.npmjs.org`): it sends the names of the team's private packages there.

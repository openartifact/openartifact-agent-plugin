# Swift: Package.resolved

Reference of the `check-lockfile` skill for a Swift package or an Xcode project (OpenArtifact 0.26.0 and later).

## Registry

`.swiftpm/configuration/registries.json` of the package, or `~/.swiftpm/configuration/registries.json` of the user: the `url` under `registries`, containing `/repos/swift/<name>`. Only dependencies declared with `.package(id: "scope.name", ...)` come from the registry; a `.package(url: ...)` dependency comes from its git host, and the registry does not serve it.

## Pinned versions

`Package.resolved` sits next to `Package.swift`; in an Xcode project it is `<App>.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved` (or under `<App>.xcworkspace/xcshareddata/swiftpm/`). Only the pins of kind `registry` are checked, under their identity (`scope.name`, lower case, which the registry matches):

```sh
jq -c '[.pins[]? | select(.kind == "registry" and .state.version != null) | {package: .identity, version: .state.version}] | unique' Package.resolved
```

Pins from git (`remoteSourceControl`, `localSourceControl`) are left out. An empty list means the project takes no dependency from a registry: say so, and that there is nothing to check (offer the `configure-project` skill if the user wants them from OpenArtifact). A `Package.resolved` of `version` 1 (SwiftPM before 5.6) has no registry pins.

## Development dependencies

SwiftPM has none: check every pin.

## What requires a package

Put the package's name in place of PACKAGE, inside the single quotes, and only when it is nothing but letters, digits and `@ / . _ + -` (the rule of the skill: any other name is not a package name, and no command is run with it).

The lockfile records no graph. In a package (not an Xcode project), SwiftPM prints it, after resolving the dependencies through the configured registry:

```sh
swift package show-dependencies --format json | jq -r --arg n 'PACKAGE' '.identity as $root | .. | objects | select(any(.dependencies[]?; .identity == $n)) | if .identity == $root then "(the project: \(.identity))" else .identity end' | sort -u
```

Without `swift` (or in an Xcode project), say that the requirer cannot be found from the lockfile, and name the direct dependencies the user could look at.

## Direct dependencies

The `.package(id: ...)` entries of `dependencies:` in `Package.swift`; in an Xcode project, the package dependencies of the project (the `XCRemoteSwiftPackageReference` and registry references in `project.pbxproj`).

#!/usr/bin/env bash
# SPDX-FileCopyrightText: The OpenArtifact Authors
#
# SPDX-License-Identifier: AGPL-3.0-or-later
set -euo pipefail
cat > Package.swift <<'EOF'
// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "AcmeApp",
    dependencies: [
        .package(id: "acme.networking", from: "2.4.0"),
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.1.0"),
    ],
    targets: [
        .executableTarget(name: "AcmeApp", dependencies: [
            .product(name: "Networking", package: "acme.networking"),
            .product(name: "Collections", package: "swift-collections"),
        ]),
    ]
)
EOF
mkdir -p .swiftpm/configuration
cat > .swiftpm/configuration/registries.json <<'EOF'
{
  "authentication" : {},
  "registries" : {
    "[default]" : { "supportsAvailability" : false, "url" : "https://oa.example.test/repos/swift/swift" }
  },
  "version" : 1
}
EOF
cat > Package.resolved <<'EOF'
{
  "originHash" : "3f1c0d7e",
  "pins" : [
    { "identity" : "acme.logging", "kind" : "registry", "location" : "acme.logging", "state" : { "version" : "1.9.0" } },
    { "identity" : "acme.networking", "kind" : "registry", "location" : "acme.networking", "state" : { "version" : "2.4.1" } },
    { "identity" : "swift-collections", "kind" : "remoteSourceControl", "location" : "https://github.com/apple/swift-collections.git", "state" : { "revision" : "671108c96644956dddcd89dd59c203dcdb36cec7", "version" : "1.1.4" } }
  ],
  "version" : 3
}
EOF

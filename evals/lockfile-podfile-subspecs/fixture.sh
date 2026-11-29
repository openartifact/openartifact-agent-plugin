#!/usr/bin/env bash
# SPDX-FileCopyrightText: The OpenArtifact Authors
#
# SPDX-License-Identifier: AGPL-3.0-or-later
set -euo pipefail
cat > Podfile <<'EOF'
platform :ios, '15.0'
source 'https://oa.example.test/repos/cocoapods/'

target 'AcmeApp' do
  use_frameworks!
  pod 'Alamofire', '~> 5.9'
  pod 'Firebase/Analytics', '~> 10.25'
  pod 'LocalKit', :path => '../LocalKit'
end
EOF
cat > Podfile.lock <<'EOF'
PODS:
  - Alamofire (5.9.1)
  - Firebase/Analytics (10.25.0):
    - Firebase/Core
  - Firebase/Core (10.25.0):
    - FirebaseAnalytics (~> 10.25.0)
  - FirebaseAnalytics (10.25.0):
    - GoogleAppMeasurement (= 10.25.0)
    - "GoogleUtilities/Logger (~> 7.11)"
  - GoogleAppMeasurement (10.25.0)
  - "GoogleUtilities/Logger (7.13.3)"
  - SwiftyJSON (5.0.2)
  - LocalKit (0.1.0)

DEPENDENCIES:
  - Alamofire (~> 5.9)
  - Firebase/Analytics (~> 10.25)
  - LocalKit (from `../LocalKit`)
  - SwiftyJSON (~> 5.0)

SPEC REPOS:
  "https://oa.example.test/repos/cocoapods/":
    - Alamofire
    - Firebase
    - FirebaseAnalytics
    - GoogleAppMeasurement
    - GoogleUtilities
  trunk:
    - SwiftyJSON

EXTERNAL SOURCES:
  LocalKit:
    :path: "../LocalKit"

SPEC CHECKSUMS:
  Alamofire: f36a35757af4587d8e4f4bfa223ad10be2422b8c

PODFILE CHECKSUM: 2e4b0a5c

COCOAPODS: 1.15.2
EOF

#!/bin/bash
set -euo pipefail

# Record reproducibility facts only, excluding serial numbers, hostnames,
# home paths, user identifiers, and installed certificate information.
printf 'Architecture: '
uname -m
printf 'macOS: '
sw_vers -productVersion
printf '\nXcode:\n'
xcodebuild -version
printf '\nSwift:\n'
swift --version
printf '\nClang:\n'
clang --version
printf '\nmacOS SDK: '
xcrun --sdk macosx --show-sdk-version

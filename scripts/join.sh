#!/usr/bin/env bash
# Linux/macOS: join the parts and verify SHA-256 of the result.
set -euo pipefail
cd "$(dirname "$0")/.."
cat installer/orca-windows-setup.exe.part* > orca-windows-setup.exe
sed 's#  .*#  orca-windows-setup.exe#' installer/SHA256SUMS-installer.txt | sha256sum -c -

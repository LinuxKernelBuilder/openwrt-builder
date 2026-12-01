#!/usr/bin/env bash
set -euo pipefail
mkdir -p evidence
./run.sh evidence/catalog catalog --version 25.12.6 --target x86/64
jq -e '.profiles.generic.images | length > 0' evidence/catalog/upstream-profiles.json

#!/usr/bin/env bash
# Run unit tests when tests/unit contains at least one *.test.ts file.
set -euo pipefail

if [[ -d tests/unit && -n $(find tests/unit -name "*.test.ts" -print -quit) ]]; then
	bun test tests/unit
else
	echo "No unit tests found, skipping"
fi

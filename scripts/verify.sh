#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

# Keep Flutter/Pub state outside the repo if HOME is non-writable in CI/sandboxes.
export PUB_CACHE="${PUB_CACHE:-${HOME:-/tmp}/.pub-cache}"

PASS_COUNT=0
FAIL_COUNT=0
RESULTS=()

run_check() {
  local dir="$1"
  local rel="${dir#"$ROOT_DIR"/}"
  local kind="dart"
  if grep -qE "sdk:\s*flutter" "$dir/pubspec.yaml"; then
    kind="flutter"
  fi

  echo "============================================================"
  echo "Checking [$kind]: $rel"
  echo "============================================================"

  local status="PASS"
  if (
    cd "$dir"
    if [ "$kind" = "flutter" ]; then
      flutter pub get --no-example >/dev/null
      flutter analyze --no-pub
      flutter test --no-pub -j 1
    else
      dart pub get >/dev/null
      dart analyze --fatal-infos
      dart test
    fi
  ); then
    PASS_COUNT=$((PASS_COUNT + 1))
  else
    status="FAIL"
    FAIL_COUNT=$((FAIL_COUNT + 1))
  fi

  RESULTS+=("$status | $kind | $rel")
}

while IFS= read -r pubspec; do
  run_check "$(dirname "$pubspec")"
done < <(find "$ROOT_DIR" -name "pubspec.yaml" \
  -not -path "*/.dart_tool/*" \
  -not -path "*/build/*" \
  -not -path "*/node_modules/*" | sort)

if [ -f "$ROOT_DIR/backend/mock-api/package.json" ] && command -v node >/dev/null 2>&1; then
  echo "============================================================"
  echo "Checking [node]: backend/mock-api"
  echo "============================================================"
  if (cd "$ROOT_DIR/backend/mock-api" && npm test); then
    PASS_COUNT=$((PASS_COUNT + 1))
    RESULTS+=("PASS | node | backend/mock-api")
  else
    FAIL_COUNT=$((FAIL_COUNT + 1))
    RESULTS+=("FAIL | node | backend/mock-api")
  fi
fi

echo ""
echo "==================== VERIFICATION SUMMARY ===================="
printf "%-6s | %-8s | %s\n" "STATUS" "TYPE" "PACKAGE"
echo "-------+----------+-----------------------------------------"
for row in "${RESULTS[@]}"; do
  echo "$row"
done
echo "------------------------------------------------------------"
echo "Passed: $PASS_COUNT   Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -ne 0 ]; then
  exit 1
fi

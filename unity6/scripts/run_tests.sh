#!/usr/bin/env bash
# run_tests.sh - Automated test runner for Unity 6 projects (EditMode & PlayMode).
set -euo pipefail

PROJECT_PATH="${1:-.}"
TEST_PLATFORM="${2:-EditMode}" # EditMode or PlayMode
RESULTS_PATH="${3:-TestResults/results.xml}"

echo "=== Unity 6 Automated Test Runner ==="
echo "Project Path:  ${PROJECT_PATH}"
echo "Test Platform: ${TEST_PLATFORM}"
echo "Results Path:  ${RESULTS_PATH}"

mkdir -p "$(dirname "$RESULTS_PATH")"

echo "Executing tests via Unity CLI..."
unity test \
  --project-path "$PROJECT_PATH" \
  --test-platform "$TEST_PLATFORM" \
  --test-results "$RESULTS_PATH" \
  --non-interactive \
  --quiet

echo "=== Test Execution Complete ==="
if [ -f "$RESULTS_PATH" ]; then
    echo "✅ Test results generated at: ${RESULTS_PATH}"
    if grep -q 'result="Failed"' "$RESULTS_PATH" 2>/dev/null; then
        echo "❌ Test failures detected! Check ${RESULTS_PATH} for details."
        exit 1
    else
        echo "🎉 All tests passed successfully!"
    fi
else
    echo "⚠️ Warning: Test execution ended, but test results XML was not found."
fi

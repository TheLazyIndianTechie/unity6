#!/usr/bin/env bash
# run_profiling_session.sh - Executes a Unity 6 profiling session with deep profiling & log output.
set -euo pipefail

PROJECT_PATH="${1:-.}"
OUTPUT_LOG="${2:-TestResults/profiler_session.log}"
TARGET_PLATFORM="${3:-Mobile}"

echo "=== Unity 6 Headless Profiling Session Runner ==="
echo "Project Path:    ${PROJECT_PATH}"
echo "Output Log:      ${OUTPUT_LOG}"
echo "Target Platform: ${TARGET_PLATFORM}"

mkdir -p "$(dirname "$OUTPUT_LOG")"

echo "Executing Unity with active profiler logging..."
unity test \
  --project-path "$PROJECT_PATH" \
  --test-platform PlayMode \
  --test-results "TestResults/profiler_tests.xml" \
  --non-interactive \
  -- -profiler-enable -profiler-log-file "$OUTPUT_LOG" || true

echo "=== Profiling Run Finished ==="
if [ -f "$OUTPUT_LOG" ]; then
    echo "Parsing profiling results..."
    python3 "$(dirname "$0")/profile_performance.py" "$OUTPUT_LOG" --platform "$TARGET_PLATFORM"
else
    echo "⚠️ Warning: Profiler log file '$OUTPUT_LOG' was not generated."
fi

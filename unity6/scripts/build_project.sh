#!/usr/bin/env bash
# build_project.sh - Headless build runner for Unity 6 projects using unity CLI.
set -euo pipefail

PROJECT_PATH="${1:-.}"
BUILD_TARGET="${2:-StandaloneOSX}"
OUTPUT_PATH="${3:-Builds/Output}"

echo "=== Unity 6 Headless Build Runner ==="
echo "Project Path: ${PROJECT_PATH}"
echo "Build Target: ${BUILD_TARGET}"
echo "Output Path:   ${OUTPUT_PATH}"

# Ensure parent output directory exists
mkdir -p "$(dirname "$OUTPUT_PATH")"

echo "Executing headless build via Unity CLI..."
unity build \
  --project-path "$PROJECT_PATH" \
  --build-target "$BUILD_TARGET" \
  --output-path "$OUTPUT_PATH" \
  --non-interactive \
  --quiet

echo "=== Build Execution Finished ==="
if [ -e "$OUTPUT_PATH" ] || [ -d "$OUTPUT_PATH" ]; then
    echo "✅ Build artifact successfully created at: ${OUTPUT_PATH}"
else
    echo "⚠️ Warning: Build finished, but output path '${OUTPUT_PATH}' was not verified."
fi

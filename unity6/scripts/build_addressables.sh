#!/usr/bin/env bash
# build_addressables.sh - Headless Addressable Asset Bundles build runner for Unity 6.
set -euo pipefail

PROJECT_PATH="${1:-.}"
BUILD_TARGET="${2:-StandaloneOSX}"

echo "=== Unity 6 Addressables Asset Bundle Builder ==="
echo "Project Path: ${PROJECT_PATH}"
echo "Build Target: ${BUILD_TARGET}"

if [ ! -f "${PROJECT_PATH}/ProjectSettings/ProjectVersion.txt" ]; then
    echo "Error: '${PROJECT_PATH}' is not a valid Unity project."
    exit 1
fi

echo "Building Addressables content via Unity CLI..."
unity build \
  --project-path "$PROJECT_PATH" \
  --build-target "$BUILD_TARGET" \
  --execute-method "UnityEditor.AddressableAssets.Settings.AddressableAssetSettings.BuildPlayerContent" \
  --non-interactive \
  --quiet

echo "=== Addressables Build Complete ==="

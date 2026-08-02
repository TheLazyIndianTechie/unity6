#!/usr/bin/env bash
# clean_project.sh - Purges temporary cache, lockfiles, and build artifacts for a Unity project.
set -euo pipefail

PROJECT_PATH="${1:-.}"
DEEP_CLEAN="${2:-false}" # Set to true to also purge Library/

echo "=== Unity 6 Project Cleanup Utility ==="
echo "Project Path: ${PROJECT_PATH}"

if [ ! -f "${PROJECT_PATH}/ProjectSettings/ProjectVersion.txt" ]; then
    echo "Error: '${PROJECT_PATH}' is not a valid Unity project (missing ProjectVersion.txt)."
    exit 1
fi

echo "Removing locks and temporary folders..."
rm -rf "${PROJECT_PATH}/Temp"
rm -rf "${PROJECT_PATH}/Logs"
rm -rf "${PROJECT_PATH}/obj"

if [ "$DEEP_CLEAN" = "true" ]; then
    echo "Deep clean requested: Purging Library/ folder..."
    rm -rf "${PROJECT_PATH}/Library"
fi

echo "✅ Cleanup complete!"

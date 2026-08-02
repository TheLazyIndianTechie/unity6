#!/usr/bin/env bash
# bootstrap_project.sh - Automates Unity 6 project creation, pipeline installation, and verification.
set -euo pipefail

PROJECT_NAME="${1:-MyGame}"
TARGET_DIR="${2:-.}"
EDITOR_VERSION="${3:-}"
TEMPLATE="${4:-com.unity.template.urp-blank}"

echo "=== Unity 6 Project Bootstrapper ==="

# Step 1: Detect editor if not specified
if [ -z "$EDITOR_VERSION" ]; then
    echo "[1/4] Detecting installed Unity 6 editor..."
    EDITOR_VERSION=$(unity editors --installed --json 2>/dev/null | grep -o '"version": "[^"]*"' | head -n 1 | cut -d'"' -f4 || true)
    if [ -z "$EDITOR_VERSION" ]; then
        echo "Error: No installed Unity editor detected. Please install an editor or specify version."
        exit 1
    fi
    echo "Found Unity Editor version: $EDITOR_VERSION"
else
    echo "[1/4] Using specified Editor version: $EDITOR_VERSION"
fi

# Step 2: Create project
PROJECT_PATH="${TARGET_DIR}/${PROJECT_NAME}"
echo "[2/4] Creating project '${PROJECT_NAME}' at '${PROJECT_PATH}' using template '${TEMPLATE}'..."
unity projects new "$PROJECT_NAME" \
  --editor-version "$EDITOR_VERSION" \
  --template "$TEMPLATE" \
  --path "$TARGET_DIR" \
  --non-interactive

# Step 3: Install Pipeline package
echo "[3/4] Installing Unity Pipeline package..."
unity pipeline install --project-path "$PROJECT_PATH" --non-interactive

# Step 4: Verification
echo "[4/4] Verifying setup..."
if [ -f "${PROJECT_PATH}/Packages/manifest.json" ]; then
    if grep -q "com.unity.pipeline" "${PROJECT_PATH}/Packages/manifest.json"; then
        echo "✅ Pipeline package present in manifest.json"
    else
        echo "⚠️ Warning: Pipeline package not detected in manifest.json"
    fi
else
    echo "Error: Project manifest.json not found!"
    exit 1
fi

echo "=== Project Bootstrap Complete ==="

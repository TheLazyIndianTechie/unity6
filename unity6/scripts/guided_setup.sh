#!/usr/bin/env bash
# guided_setup.sh - Interactive Pre-Flight Environment Checker & Guided Onboarding for Unity 6.
set -euo pipefail

echo "============================================================"
echo "      🎮 Unity 6 Skill — Environment Pre-Flight Checker     "
echo "============================================================"
echo ""

ERRORS=0
WARNINGS=0

# Step 1: Check Unity CLI Installation
echo "[1/6] Checking Unity CLI installation..."
if command -v unity &> /dev/null; then
    CLI_VER=$(unity --version 2>/dev/null || echo "Unknown")
    echo "  ✅ Unity CLI is installed: v${CLI_VER}"
else
    echo "  ❌ Unity CLI binary ('unity') was not found in PATH."
    echo "     👉 To install Unity CLI, run:"
    echo "        npm install -g @unity/cli   (or download from https://docs.unity.com/cli)"
    ERRORS=$((ERRORS + 1))
fi

# Step 2: Check Unity Authentication Status
echo ""
echo "[2/6] Checking Unity Account Authentication..."
if command -v unity &> /dev/null; then
    if unity auth status --json 2>/dev/null | grep -q '"signedIn": true'; then
        echo "  ✅ Unity Account is authenticated."
    else
        echo "  ⚠️ Not signed into Unity Account."
        echo "     👉 Please run: unity auth login"
        WARNINGS=$((WARNINGS + 1))
    fi
else
    echo "  ⚠️ Skipped (Unity CLI not installed)."
fi

# Step 3: Check Unity License Activation
echo ""
echo "[3/6] Checking Active Unity License..."
if command -v unity &> /dev/null; then
    if unity license status --json 2>/dev/null | grep -q '"active": true'; then
        echo "  ✅ Unity License is active."
    else
        echo "  ⚠️ No active Unity License detected."
        echo "     👉 Please run: unity license activate"
        WARNINGS=$((WARNINGS + 1))
    fi
else
    echo "  ⚠️ Skipped (Unity CLI not installed)."
fi

# Step 4: Check Installed Unity 6 Editors
echo ""
echo "[4/6] Checking Installed Unity 6 Editors..."
if command -v unity &> /dev/null; then
    INSTALLED_EDITORS=$(unity editors --installed --json 2>/dev/null || echo "[]")
    if echo "$INSTALLED_EDITORS" | grep -q '"version"'; then
        echo "  ✅ Found installed Unity Editor(s):"
        echo "$INSTALLED_EDITORS" | grep -o '"version": "[^"]*"' | cut -d'"' -f4 | sed 's/^/     - /'
    else
        echo "  ❌ No installed Unity Editors found on this machine."
        echo "     👉 To list available versions: unity releases"
        echo "     👉 To install Unity 6:        unity install 6000.7.0a3"
        ERRORS=$((ERRORS + 1))
    fi
else
    echo "  ⚠️ Skipped (Unity CLI not installed)."
fi

# Step 5: Check Environment Diagnostics (unity doctor)
echo ""
echo "[5/6] Running Unity Doctor Environment Diagnostics..."
if command -v unity &> /dev/null; then
    unity doctor --quiet 2>/dev/null && echo "  ✅ Unity Doctor diagnostics passed clean." || echo "  ⚠️ Unity Doctor reported warnings. Run 'unity doctor' for details."
else
    echo "  ⚠️ Skipped (Unity CLI not installed)."
fi

# Step 6: Final Summary
echo ""
echo "============================================================"
echo "                   Pre-Flight Summary                       "
echo "============================================================"
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo "🎉 All pre-flight checks PASSED! Your environment is ready for Unity 6."
elif [ $ERRORS -eq 0 ]; then
    echo "⚠️ Environment is functional with $WARNINGS warning(s). Review recommendations above."
else
    echo "❌ $ERRORS critical issue(s) detected. Please follow the instructions above to complete setup."
fi
echo ""

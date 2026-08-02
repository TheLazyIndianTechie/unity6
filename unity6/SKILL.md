---
name: unity6
description: Automate Unity 6 project initialization, package management, headless builds, automated testing, log diagnostics, addressables builds, project settings configuration, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, editor setup, project creation, pipeline, build automation, test runner, package installation, log analysis, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, dependency management, automated test execution, headless build automation, log diagnostics, project cleanup, and CI/CD workflow integration using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI is currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The Unity 6 agent pipeline consists of 8 modular phases:

1. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
2. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
3. **Manage Packages & Pipeline** — Install Unity Pipeline and package dependencies (`unity pipeline install`, `Packages/manifest.json`)
4. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
5. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
6. **Addressables & Content Bundles** — Build Addressable asset bundles for live-ops content (`scripts/build_addressables.sh`)
7. **Log Diagnostics & Cleanup** — Parse `Editor.log` for errors and purge build caches (`scripts/parse_editor_log.py`, `scripts/clean_project.sh`)
8. **Process & Pipeline Verification** — Monitor live editor PIDs, pipeline active status, and lockfiles (`unity pipeline list`)

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

---

## Helper Scripts & Templates

Pre-configured bash/python scripts and templates are available for streamlined execution:

- **`scripts/bootstrap_project.sh`**: Auto-detects editor, creates project, installs Pipeline package, and verifies `manifest.json`.
- **`scripts/build_project.sh`**: Headless build runner with platform targets and output paths.
- **`scripts/run_tests.sh`**: Executes EditMode/PlayMode unit/integration tests and checks results.
- **`scripts/parse_editor_log.py`**: Parses `Editor.log` for compilation errors, warnings, and Safe Mode triggers.
- **`scripts/clean_project.sh`**: Purges temporary caches (`Temp/`, `Logs/`, lockfiles, and optionally `Library/`).
- **`scripts/build_addressables.sh`**: Automated Addressables content build execution.
- **`scripts/configure_settings.py`**: Configures active color space and scripting settings.
- **`templates/unity-ci.yml`**: Reusable GitHub Actions workflow for PR testing and release builds.

---

## Step-by-Step Instructions

### Step 1: Check Installed Editors

List all installed Unity editors and extract the version string needed for project creation:

```bash
unity editors --installed --json
```

Output example:
```json
{
  "version": "6000.7.0a3",
  "location": "/Volumes/ExtDev/Applications/6000.7.0a3/Unity.app",
  "architecture": "arm64"
}
```

---

### Step 2: Create a Project from a Template

```bash
unity projects new <project-name> \
  --editor-version <version> \
  --template <template-id> \
  --path <parent-directory> \
  --non-interactive
```

Common template IDs:
- `com.unity.template.urp-blank` — 3D with Universal Render Pipeline (Recommended)
- `com.unity.template.universal-2d` — 2D + URP

---

### Step 3: Package & Pipeline Setup

```bash
unity pipeline install --project-path <path> --non-interactive
```

---

### Step 4: Automated Testing (`unity test`)

```bash
unity test \
  --project-path <project-path> \
  --test-platform EditMode \
  --test-results <path-to-results.xml> \
  --non-interactive \
  --quiet
```

---

### Step 5: Headless Build Automation (`unity build`)

```bash
unity build \
  --project-path <project-path> \
  --build-target StandaloneOSX \
  --output-path <output-file-or-dir> \
  --non-interactive \
  --quiet
```

---

### Step 6: Log Parsing & Project Diagnostics

Parse Editor logs after failed builds or tests:

```bash
python3 unity6/scripts/parse_editor_log.py <project-path>/Logs/Editor.log --json
```

Clean build caches and purge lockfiles:

```bash
./unity6/scripts/clean_project.sh <project-path>
```

---

## Error Scenarios

### 1. Build Failed: Missing Target Support Module
- **Error**: `BuildTarget 'Android' is not supported by installed Editor`
- **Fix**: Install required platform build support module for target editor version.

### 2. Editor in Safe Mode (Compilation Errors)
- **Error**: `Safe Mode: true` when opening project or running tests.
- **Fix**: Parse log errors using `python3 unity6/scripts/parse_editor_log.py <project-path>/Logs/Editor.log`. Fix broken C# scripts and re-run.

### 3. UnityLockfile Conflict
- **Error**: `Project is locked by another Unity process`
- **Fix**: Run `./unity6/scripts/clean_project.sh <project-path>` to purge locks.

---

## CI/CD Best Practices

1. **Always set non-interactive flags**: `--non-interactive`, `--json`, `--quiet`
2. **Pin Editor Version**: Read `ProjectSettings/ProjectVersion.txt` to enforce exact version consistency across dev and CI runners.
3. **Save Artifacts**: Store test XML results (`TestResults/`) and build binaries (`Builds/`) as workflow artifacts in GitHub Actions / CI pipeline.
4. **Log Inspection**: Inspect `<project-path>/Logs/Editor.log` upon build or test failures for detailed tracebacks.

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity 6 Manual: https://docs.unity.com/6000/Manual/
- Skill Scripts: `scripts/bootstrap_project.sh`, `scripts/build_project.sh`, `scripts/run_tests.sh`, `scripts/parse_editor_log.py`, `scripts/clean_project.sh`, `scripts/build_addressables.sh`, `scripts/configure_settings.py`

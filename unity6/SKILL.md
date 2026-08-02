---
name: unity6
description: Automate Unity 6 project initialization, package management, headless builds, automated testing, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, editor setup, project creation, pipeline, build automation, test runner, package installation, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, dependency management, automated test execution, and build automation using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI is currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The Unity 6 agent pipeline consists of 6 modular phases:

1. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
2. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
3. **Manage Packages & Pipeline** — Install Unity Pipeline and package dependencies (`unity pipeline install`, `Packages/manifest.json`)
4. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
5. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
6. **Process & Pipeline Verification** — Monitor live editor PIDs, pipeline active status, and lockfiles (`unity pipeline list`)

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

---

## Helper Scripts

Pre-configured bash scripts are located in `scripts/` for streamlined shell execution:

- **`scripts/bootstrap_project.sh`**: Auto-detects editor, creates project, installs Pipeline package, and verifies `manifest.json`.
  ```bash
  ./unity6/scripts/bootstrap_project.sh MyGame /path/to/parent 6000.7.0a3 com.unity.template.urp-blank
  ```
- **`scripts/build_project.sh`**: Headless build runner with platform targets and output paths.
  ```bash
  ./unity6/scripts/build_project.sh /path/to/project StandaloneOSX Builds/OSX/MyGame.app
  ```
- **`scripts/run_tests.sh`**: Executes EditMode/PlayMode unit/integration tests and checks results.
  ```bash
  ./unity6/scripts/run_tests.sh /path/to/project EditMode TestResults/editmode-results.xml
  ```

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

**What to extract**:
- `version`: Use this value for the `--editor-version` flag in project creation
- `location`: Informational only; the CLI handles path resolution
- `architecture`: Verify it matches your machine (e.g., `arm64` for Apple Silicon)

If no editors are installed, use `unity projects require` in Step 2 to auto-install the required editor version.

---

### Step 2: Create a Project from a Template

Create a new project using the specified editor version and template ID:

```bash
unity projects new <project-name> \
  --editor-version <version> \
  --template <template-id> \
  --path <parent-directory> \
  --non-interactive
```

**Example**:
```bash
unity projects new MyGame \
  --editor-version 6000.7.0a3 \
  --template com.unity.template.urp-blank \
  --path /path/to/projects \
  --non-interactive
```

**Available Templates**: Enumerate templates available for an editor version:
```bash
unity templates list --editor 6000.7.0a3 --json
```

Common template IDs:
- `com.unity.template.urp-blank` — 3D with Universal Render Pipeline (Recommended)
- `com.unity.template.universal-2d` — 2D + URP
- `com.unity.template.hdrp-blank` — High Definition Render Pipeline

If the editor is missing:
```bash
unity projects require /path/to/projects/MyGame --yes --non-interactive
```

---

### Step 3: Package & Pipeline Setup

#### 3a. Install Pipeline Package
The Pipeline package enables headless build automation and editor instance registration:

```bash
unity pipeline install --project-path <path> --non-interactive
```

Verify installation in project manifest:
```bash
grep "com.unity.pipeline" <project-path>/Packages/manifest.json
```

#### 3b. Manage Unity Packages
Add or update dependencies directly in `Packages/manifest.json` or via CLI when supported:

```json
{
  "dependencies": {
    "com.unity.inputsystem": "1.7.0",
    "com.unity.render-pipelines.universal": "17.0.3",
    "com.unity.pipeline": "0.4.0-exp.1"
  }
}
```

---

### Step 4: Automated Testing (`unity test`)

Run unit and integration tests headlessly without opening the graphical editor interface.

#### 4a. Run EditMode Tests
EditMode tests execute unit tests for scripts, utilities, and Editor extensions:

```bash
unity test \
  --project-path <project-path> \
  --test-platform EditMode \
  --test-results <path-to-results.xml> \
  --non-interactive \
  --quiet
```

#### 4b. Run PlayMode Tests
PlayMode tests execute runtime game logic, physics, and scene interactions:

```bash
unity test \
  --project-path <project-path> \
  --test-platform PlayMode \
  --test-results <path-to-results.xml> \
  --non-interactive \
  --quiet
```

#### 4c. Test Filtering & Coverage
Run specific test classes or methods with test filtering:

```bash
unity test \
  --project-path <project-path> \
  --test-platform EditMode \
  --test-filter "PlayerTests.Movement*" \
  --test-results TestResults/filtered.xml \
  --non-interactive
```

---

### Step 5: Headless Build Automation (`unity build`)

Perform automated headless builds using specified target platforms and build profiles.

#### 5a. Build Command Syntax

```bash
unity build \
  --project-path <project-path> \
  --build-target <target-platform> \
  --output-path <output-file-or-dir> \
  --non-interactive \
  --quiet
```

#### 5b. Supported Build Targets (`--build-target`)
- `StandaloneOSX` — macOS Application (.app bundle)
- `StandaloneWindows64` — Windows 64-bit Executable (.exe)
- `StandaloneLinux64` — Linux 64-bit Executable
- `iOS` — Xcode Project structure
- `Android` — Android APK / AAB package
- `WebGL` — WebGL web build directory
- `Server` — Headless dedicated server binary

#### 5c. Example: Standalone OSX Build
```bash
unity build \
  --project-path /Volumes/ExtDev/GameDev/Unity/MyGame \
  --build-target StandaloneOSX \
  --output-path /Volumes/ExtDev/GameDev/Unity/MyGame/Builds/OSX/MyGame.app \
  --non-interactive
```

---

### Step 6: Verification & Editor Instance Control

#### 6a. Verify Active Pipeline
Open project in automated mode:
```bash
unity open <project-path> -- -automated
```

Check active editor instance and PID:
```bash
unity pipeline list --json
```

Output example:
```json
[
  {
    "project": "MyGame",
    "path": "/path/to/projects/MyGame",
    "pid": 45123,
    "running": true,
    "pipeline": true,
    "version": "0.4.0-exp.1"
  }
]
```

#### 6b. Process Management & Lockfile Cleanup
To safely close or terminate a running editor process:
1. Locate PID via `unity pipeline list --json`
2. Terminate process gracefully: `kill -15 <PID>` (or `kill -9 <PID>` if unresponsive)
3. If editor crashed or terminated uncleanly, check and remove residual lockfiles before re-opening:
   ```bash
   rm -f <project-path>/Temp/UnityLockfile
   ```

---

## Error Scenarios

### 1. Build Failed: Missing Target Support Module
- **Error**: `BuildTarget 'Android' is not supported by installed Editor`
- **Fix**: Ensure target platform support module (e.g. Android Build Support) is installed for the target editor version using Unity Hub / CLI module installer.

### 2. Editor in Safe Mode (Compilation Errors)
- **Error**: `Safe Mode: true` when opening project or running tests.
- **Fix**:
  1. Inspect compilation errors: `cat <project-path>/Logs/Editor.log | grep -i "error"`
  2. Fix broken C# scripts or missing references in `Assets/`
  3. Re-run test or build command once script compilation succeeds.

### 3. UnityLockfile Conflict
- **Error**: `Project is locked by another Unity process`
- **Fix**: Check running processes with `ps aux | grep Unity`. If no Unity process is active, delete lockfile: `rm -f <project-path>/Temp/UnityLockfile`.

### 4. License Activation Required
- **Error**: `License activation required`
- **Fix**: Run `unity license activate` (requires browser login) or ensure valid license file/token is set in CI environment variables (`UNITY_LICENSE`).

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
- Skill Scripts: `scripts/bootstrap_project.sh`, `scripts/build_project.sh`, `scripts/run_tests.sh`

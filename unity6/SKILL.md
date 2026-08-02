---
name: unity6
description: Automate Unity 6 project initialization with the Unity CLI. When the user mentions Unity, editor setup, project creation, pipeline, build profiles, or any agent workflow involving Unity editor management, use this skill. Use liberally—this skill covers the entire Unity project bootstrap pipeline.
---

# Unity 6 Project Setup (Modern `unity` CLI)

**What This Skill Does**

Automates Unity 6 project setup end-to-end using the modern `unity` CLI (v1.0.0-beta.3 or later): check available editors, create projects from templates, install the Pipeline package, and verify the build environment in CI-friendly mode.

**Beta Notice**

The `unity` CLI is currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The complete project initialization pipeline consists of 4 sequential steps:

1. **Enumerate Installed Editors** — List available Unity editors and their versions/architectures using `unity editors --installed --json`
2. **Create Project from Template** — Spin up a new Unity project with a specific template (URP, 2D, etc.) via `unity projects new`
3. **Install Pipeline Package** — Add the Pipeline package to enable build automation via `unity pipeline install`
4. **Verify Build Environment** — Confirm the Pipeline is active and the editor instance is registered via `unity pipeline list`

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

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
- `architecture`: Verify it matches your machine (e.g., arm64 for Apple Silicon)

If no editors are installed, proceed to Step 2 — the `unity projects require` command will auto-install the specified editor.

### Step 2: Create a Project from a Template

Use the version from Step 1 and a template ID to create a new project:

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

This creates a project at `/path/to/projects/MyGame`.

**If the editor is not installed**, use `unity projects require` to auto-install it:

```bash
unity projects require /path/to/projects/MyGame --yes --non-interactive
```

### Step 3: Install the Pipeline Package

Once the project exists, install the Pipeline package to enable build automation and editor instance management:

```bash
unity pipeline install --project-path <path> --non-interactive
```

**Example**:
```bash
unity pipeline install --project-path /path/to/projects/MyGame --non-interactive
```

The Pipeline package is required for `unity pipeline list` to work and for headless builds.

### Step 4: Verify the Build Environment

**Step 4a: Verify Pipeline Package Installation** (works without opening editor)

Check that the Pipeline package was added to the project:

```bash
grep "com.unity.pipeline" <project-path>/Packages/manifest.json
```

Expected output:
```
"com.unity.pipeline": "0.4.0-exp.1"
```

**Step 4b: Open the Project and Verify Live Pipeline Status** (requires editor)

Open the project in the Unity Editor with the `-automated` flag to prevent modal dialogs from interrupting automation workflows:

```bash
unity open <project-path> -- -automated
```

Once the editor is running, verify the pipeline is active:

```bash
unity pipeline list
```

Output example:
```
Project                Path                           PID    Running  Pipeline  Version         Update Available
UnitySkillsTest        /Volumes/.../UnitySkillsTest  12345  true     true      0.4.0-exp.1     false
```

**Step 4c: Run a Pipeline Command** (optional, confirms full integration)

Execute a pipeline-aware command to ensure the project can respond to build automation:

```bash
unity pipeline list --json
```

This JSON output confirms the project is fully initialized and the Pipeline can receive commands.

If any step fails:
- If manifest.json check fails (Step 4a), re-run Step 3
- If `pipeline list` shows `Pipeline: false` (Step 4b), wait 5-10 seconds for editor registration and retry
- If editor enters Safe Mode (compilation errors), fix the errors and re-run Step 4
- If JSON output is empty or malformed, ensure editor was opened with `-automated` flag

---

## Available Templates

Templates are version-specific. To enumerate templates for a given editor version:

```bash
unity templates list --editor <version> --json
```

**Example** (for version 6000.7.0a3):
```bash
unity templates list --editor 6000.7.0a3 --json
```

**Common template IDs** (verified for 6000.7.0a3):
- `com.unity.template.urp-blank` — 3D with Universal Render Pipeline (recommended for most projects)
- `com.unity.template.universal-2d` — 2D + URP
- Check the JSON output for additional templates (e.g., HDRP, NetCode, VR)

**Do NOT hardcode template IDs.** Always enumerate them at runtime, as new templates may be added or IDs may change between versions.

---

## Error Scenarios

### Project Creation Fails: Editor Not Installed

**Error**: `Editor version 6000.7.0a3 not found`

**Fix**: Use `unity projects require` to auto-install:
```bash
unity projects require /path/to/projects/MyGame --yes --non-interactive
```

Then re-run the project creation command.

### Pipeline Install Fails: Invalid Project Path

**Error**: `Project path does not exist or is not a valid Unity project`

**Fix**: Verify the project path:
- Confirm the directory exists: `ls -d /path/to/projects/MyGame`
- Confirm it contains `ProjectSettings/ProjectVersion.txt`: `cat /path/to/projects/MyGame/ProjectSettings/ProjectVersion.txt`
- If missing, re-run Step 2 to create the project

### Pipeline List Shows INACTIVE

**Error**: `Pipeline: INACTIVE` or `Pipeline package not found`

**Fix**: Reinstall Pipeline:
```bash
unity pipeline install --project-path <path> --non-interactive
```

Wait 5–10 seconds for the editor to register, then re-run `unity pipeline list`.

### Editor in Safe Mode

**Error**: `unity pipeline list` shows `Safe Mode: true`

**Meaning**: The project has C# compilation errors. Safe Mode restricts editor functionality to prevent automated workflows from proceeding with broken code.

**Fix**: User must resolve compilation errors:
1. Check the project logs: `cat <project-path>/Logs/Editor.log | grep "error"`
2. Open the editor and fix errors in the Console window
3. Once errors are resolved, editor automatically exits Safe Mode
4. Retry `unity pipeline list` to confirm Safe Mode is now false

### License Activation Required

**Error**: `License activation required` or `Editor license not found`

**Fix**: User must manually activate the editor (cannot be automated headlessly):
```bash
unity license activate
```

Interactive browser window will open. Complete the activation, then retry pipeline commands.

Check license status:
```bash
unity license
```

### Modal Dialogs Breaking Automation

**Error**: Editor hangs or pipeline commands timeout during project opening

**Fix**: Ensure the editor was opened with the `-automated` flag to suppress modal dialogs:
```bash
unity open <project-path> -- -automated
```

The `-automated` flag prevents asset import dialogs, licensing prompts, and other interruptions that would break CI/CD workflows.

---

## CI/CD Best Practices

1. **Always use non-interactive flags**: `--non-interactive`, `--json`, `--quiet`
2. **Store editor version in source control**: Read `ProjectSettings/ProjectVersion.txt` to pin editor version and avoid unexpected upgrades
3. **Cache editor installs**: If running multiple CI jobs, cache the editor location to avoid repeated downloads
4. **Timeouts**: Pipeline registration may take 5–10 seconds; allow time between `pipeline install` and `pipeline list` checks
5. **Script example**:
   ```bash
   #!/bin/bash
   set -e
   
   VERSION=$(grep "m_EditorVersion:" ProjectSettings/ProjectVersion.txt | cut -d' ' -f2)
   unity projects require . --yes --non-interactive
   unity pipeline install --project-path . --non-interactive
   sleep 5
   unity pipeline list
   ```

---

## Future Extensions (Out of Scope)

- Build automation via `unity builds`
- Automated test execution via `unity test`
- Dependency resolution and package management
- Multi-editor parallel project setups

These may be added as separate skills once the `unity` CLI stabilizes past beta.

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity 6 Release Notes: https://docs.unity.com/6000/Manual/
- Modern CLI vs. Hub CLI: This skill uses ONLY `unity` CLI. The legacy `unityhub` and Hub CLI are not supported.

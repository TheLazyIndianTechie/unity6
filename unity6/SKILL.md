---
name: unity6
description: Automate Unity 6 project initialization, environment pre-flight setup, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation, Model Context Protocol (MCP) server integration (unity mcp), editor status monitoring, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, setup, doctor, editor setup, project creation, pipeline, build automation, test runner, package installation, MCP, unity mcp, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, environment pre-flight onboarding, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), Model Context Protocol (`unity mcp`) integration for AI agents, live REPL C# code evaluation (`unity command`), status diagnostics (`unity status`), profiling analysis, and CI/CD workflow integration using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The Unity 6 agent pipeline consists of 12 modular phases:

1. **Pre-Flight Environment & Onboarding** — Run diagnostic pre-flight checks for CLI, auth, license, and editors (`scripts/guided_setup.sh`, `unity doctor`)
2. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
3. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
4. **Manage Packages & Pipeline** — Install Unity Pipeline package (`com.unity.pipeline`) and manage `Packages/manifest.json` (`unity pipeline install`)
5. **Model Context Protocol (`unity mcp`)** — Configure MCP server and client integration for AI agents (`unity mcp configure antigravity`)
6. **Live Code & Command Execution (`unity command`)** — Trigger commands on connected Editor or Player runtime instances (`unity command <command>`, `unity command --runtime <name>`)
7. **Native Pipeline Commands (`[CliCommand]`)** — Register custom C# Editor methods using `[CliCommand]` and trigger them via terminal
8. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
9. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
10. **Profiling & Optimization Analysis** — Run deep profiler sessions, native memory snapshots, and analyze CPU/GC/draw calls (`scripts/profile_performance.py`)
11. **Log Diagnostics & Cleanup** — Parse `Editor.log` for errors and purge build caches (`scripts/parse_editor_log.py`, `scripts/clean_project.sh`)
12. **Status & Process Control** — Monitor live Editor PIDs, ports, and pipeline status (`unity status`, `unity pipeline list`)

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **`com.unity.pipeline` Package**: Installed in project via `unity pipeline install`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

---

## Skill Triggers & Action Keywords

This skill is automatically activated when the user asks for any of the following Unity workflows:

- **Environment & Onboarding**: `"Check my Unity environment"`, `"Run Unity doctor"`, `"Setup Unity for first time"`
- **Project Creation**: `"Create a new Unity 6 project"`, `"Initialize URP project"`
- **Testing**: `"Run Unity EditMode tests"`, `"Run PlayMode tests"`
- **Building**: `"Build Standalone OSX binary"`, `"Build Android APK"`
- **Profiling & Optimization**: `"Profile Unity performance"`, `"Check memory allocations"`
- **MCP & Live Execution**: `"Configure Unity MCP"`, `"Run Unity live command"`

---

## Helper Scripts & C# Resources

Pre-configured C# scripts and bash/python helpers are available:

- **`scripts/guided_setup.sh`**: Pre-flight environment checker & guided interactive onboarding.
- **`resources/Editor/PipelineProfilerCommands.cs`**: Native C# `[CliCommand]` for memory snapshots and RAM diagnostics.
- **`resources/Editor/PipelineSettingsCommands.cs`**: Native C# `[CliCommand]` for ColorSpace and graphics setup.
- **`scripts/bootstrap_project.sh`**: Auto-detects editor, creates project, installs Pipeline package, and verifies `manifest.json`.
- **`scripts/build_project.sh`**: Headless build runner with platform targets and output paths.
- **`scripts/run_tests.sh`**: Executes EditMode/PlayMode unit/integration tests and checks results.
- **`scripts/profile_performance.py`**: Parses profiler logs for CPU frame time, GC allocations, and draw calls against platform budgets.
- **`scripts/parse_editor_log.py`**: Parses `Editor.log` for compilation errors, warnings, and Safe Mode triggers.
- **`scripts/clean_project.sh`**: Purges temporary caches (`Temp/`, `Logs/`, lockfiles, and optionally `Library/`).
- **`templates/unity-ci.yml`**: Reusable GitHub Actions workflow for PR testing and release builds.

---

## Step-by-Step Instructions

### Step 0: Environment Pre-Flight Checklist & Guided Setup

Run pre-flight environment diagnostics before initializing projects:

```bash
./unity6/scripts/guided_setup.sh
```

Checks CLI installation, authentication (`unity auth status`), license (`unity license status`), editor installation (`unity editors`), and environment health (`unity doctor`).

---

### Step 1: Check Installed Editors

```bash
unity editors --installed --json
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

---

### Step 3: Package & Pipeline Setup

```bash
unity pipeline install --project-path <path> --non-interactive
```

---

### Step 4: Configure Agent MCP Server & Command Execution

```bash
# Configure Antigravity MCP Server
unity mcp configure antigravity

# Check live Editor status
unity status

# Execute native pipeline command
unity command profile-analyze --platform Mobile
```

---

### Step 5: Automated Testing (`unity test`)

```bash
unity test \
  --project-path <project-path> \
  --test-platform EditMode \
  --test-results <path-to-results.xml> \
  --non-interactive \
  --quiet
```

---

### Step 6: Headless Build Automation (`unity build`)

```bash
unity build \
  --project-path <project-path> \
  --build-target StandaloneOSX \
  --output-path <output-file-or-dir> \
  --non-interactive \
  --quiet
```

---

## Error Scenarios

### 1. Missing Unity CLI Binary
- **Diagnosis**: Command `unity` is not found in PATH.
- **Fix**: Run `npm install -g @unity/cli` or download binary from https://docs.unity.com/cli.

### 2. Not Authenticated / License Missing
- **Diagnosis**: `unity auth status` or `unity license status` returns false.
- **Fix**: Run `unity auth login` to authenticate, then `unity license activate`.

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity Pipeline Package (`com.unity.pipeline`) Manual: https://docs.unity.com/6000/Manual/
- Skill Resources: `resources/Editor/PipelineProfilerCommands.cs`, `resources/Editor/PipelineSettingsCommands.cs`

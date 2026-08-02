---
name: unity6
description: Automate Unity 6 project initialization, environment pre-flight setup, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation, Model Context Protocol (MCP) server integration (unity mcp), editor status monitoring, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, /unity6, setup, doctor, editor setup, project creation, pipeline, build automation, test runner, package installation, MCP, unity mcp, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, environment pre-flight onboarding, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), Model Context Protocol (`unity mcp`) integration for AI agents, live REPL C# code evaluation (`unity command`), status diagnostics (`unity status`), profiling analysis, and CI/CD workflow integration using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Slash Commands & Sub-Skill Shortcuts

This skill repository includes modular **Sub-Skills** for target platform performance tuning:

- **`/unity6`**: Main onboarding check (`scripts/guided_setup.sh`) & general project pipeline.
- **`/unity6:android-optimize`** (or `/unity6-android-optimize`): Specialized Android optimization (ASTC 6x6, ARM64, Vulkan API, thermal throttling control).
- **`/unity6:ios-optimize`** (or `/unity6-ios-optimize`): Specialized iOS optimization (Metal API, Xcode export, IL2CPP, Jetsam RAM budgets).
- **`/unity6:webgl-optimize`** (or `/unity6-webgl-optimize`): Specialized WebGL optimization (WebAssembly WASM heap size, WebGPU fallback, Brotli compression).

---

## Workflow Overview

The Unity 6 agent pipeline consists of 12 modular phases:

1. **Pre-Flight Environment & Onboarding (`/unity6`)** — Run diagnostic pre-flight checks for CLI, auth, license, and editors (`scripts/guided_setup.sh`, `unity doctor`)
2. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
3. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
4. **Manage Packages & Pipeline** — Install Unity Pipeline package (`com.unity.pipeline`) and manage `Packages/manifest.json` (`unity pipeline install`)
5. **Model Context Protocol (`unity mcp`)** — Configure MCP server and client integration for AI agents (`unity mcp configure antigravity`)
6. **Live Code & Command Execution (`unity command`)** — Trigger commands on connected Editor or Player runtime instances (`unity command <command>`, `unity command --runtime <name>`)
7. **Native Pipeline Commands (`[CliCommand]`)** — Register custom C# Editor methods using `[CliCommand]` and trigger them via terminal
8. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
9. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
10. **Profiling & Platform Sub-Skills** — Execute platform optimization sub-skills (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`)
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

## Helper Scripts & Sub-Skill Resources

- **`unity6/scripts/guided_setup.sh`**: Pre-flight environment checker & guided interactive onboarding (`/unity6`).
- **`unity6-android-optimize/scripts/optimize_android.py`**: Android ARM64 and ASTC texture optimization script (`/unity6:android-optimize`).
- **`unity6/resources/Editor/PipelineProfilerCommands.cs`**: Native C# `[CliCommand]` for memory snapshots and RAM diagnostics.
- **`unity6/resources/Editor/PipelineSettingsCommands.cs`**: Native C# `[CliCommand]` for ColorSpace and graphics setup.
- **`unity6/scripts/bootstrap_project.sh`**: Auto-detects editor, creates project, installs Pipeline package, and verifies `manifest.json`.
- **`unity6/scripts/build_project.sh`**: Headless build runner with platform targets and output paths.
- **`unity6/scripts/run_tests.sh`**: Executes EditMode/PlayMode unit/integration tests and checks results.
- **`unity6/scripts/profile_performance.py`**: Parses profiler logs for CPU frame time, GC allocations, and draw calls against platform budgets.
- **`unity6/scripts/parse_editor_log.py`**: Parses `Editor.log` for compilation errors, warnings, and Safe Mode triggers.
- **`unity6/scripts/clean_project.sh`**: Purges temporary caches (`Temp/`, `Logs/`, lockfiles, and optionally `Library/`).
- **`unity6/templates/unity-ci.yml`**: Reusable GitHub Actions workflow for PR testing and release builds.

---

## Step-by-Step Instructions

### Step 0: Environment Pre-Flight Checklist & Guided Setup (`/unity6`)

```bash
./unity6/scripts/guided_setup.sh
```

---

### Step 1: Execute Platform Sub-Skill Optimization

```bash
# Android Optimization
python3 unity6-android-optimize/scripts/optimize_android.py <project-path>
```

---

## Error Scenarios

### 1. Missing Unity CLI Binary
- **Diagnosis**: Command `unity` is not found in PATH.
- **Fix**: Run `npm install -g @unity/cli` or download binary from https://docs.unity.com/cli.

### 2. Missing Platform Support Module
- **Diagnosis**: Build target (Android/iOS/WebGL) is not installed.
- **Fix**: Run `unity install-modules -m <module-name>` (e.g., `unity install-modules -m android`).

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity Pipeline Package (`com.unity.pipeline`) Manual: https://docs.unity.com/6000/Manual/
- Sub-Skills: `unity6-android-optimize`, `unity6-ios-optimize`, `unity6-webgl-optimize`

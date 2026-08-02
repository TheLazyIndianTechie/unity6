---
name: unity6
description: Automate Unity 6 project initialization, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation (unity command eval), profiling, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, editor setup, project creation, pipeline, build automation, test runner, package installation, live eval, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), live REPL C# code evaluation (`unity command eval`), profiling analysis, and CI/CD workflow integration using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The Unity 6 agent pipeline consists of 10 modular phases:

1. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
2. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
3. **Manage Packages & Pipeline** — Install Unity Pipeline package (`com.unity.pipeline`) and manage `Packages/manifest.json` (`unity pipeline install`)
4. **Live Code Evaluation (`unity command eval`)** — Execute live C# expressions and scripts directly in a running Editor instance without recompiling (`unity command eval`, `unity command eval_file`)
5. **Native Pipeline Commands (`[CliCommand]`)** — Register custom C# Editor methods using `[CliCommand]` and trigger them via terminal (`unity command <command-name>`)
6. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
7. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
8. **Profiling & Optimization Analysis** — Run deep profiler sessions, native memory snapshots, and analyze CPU/GC/draw calls (`unity command profile-analyze`, `scripts/profile_performance.py`)
9. **Log Diagnostics & Cleanup** — Parse `Editor.log` for errors and purge build caches (`scripts/parse_editor_log.py`, `scripts/clean_project.sh`)
10. **Process & Pipeline Verification** — Monitor live editor PIDs, pipeline active status, and lockfiles (`unity pipeline list`)

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **`com.unity.pipeline` Package**: Installed in project via `unity pipeline install`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

---

## Native Pipeline Commands (`com.unity.pipeline`)

The `com.unity.pipeline` package allows exposing C# static methods directly to the terminal using the `[CliCommand]` attribute:

### 1. Declaring Custom C# Pipeline Commands

In your Unity project (`Assets/Editor/` or `resources/Editor/`):

```csharp
using UnityEngine;
using UnityEditor;
using Unity.Pipeline.Commands;

public static class CustomPipelineCommands
{
    [CliCommand("profile-analyze", "Analyze active frame rate, memory usage, and draw calls natively.")]
    public static string AnalyzePerformance(
        [CliArg("platform", "Target platform", Required = false)] string platform = "Mobile")
    {
        Debug.Log($"Analyzing performance for {platform}...");
        return "Analysis complete.";
    }

    [CliCommand("set-color-space", "Set project active color space.")]
    public static bool SetColorSpace(
        [CliArg("space", "Linear or Gamma", Required = true)] string space)
    {
        PlayerSettings.colorSpace = space.Equals("Linear", System.StringComparison.OrdinalIgnoreCase) 
            ? ColorSpace.Linear : ColorSpace.Gamma;
        return true;
    }
}
```

### 2. Invoking Custom Commands from Terminal

List registered custom commands exposed by the running Editor:
```bash
unity command
```

Execute custom commands:
```bash
unity command profile-analyze --platform Mobile
unity command set-color-space --space Linear
```

---

## Live Code Evaluation (`unity command eval`)

Execute live C# code directly inside a running Unity Editor instance without requiring domain reloads or recompiling:

### 1. Evaluate Expression
```bash
unity command eval "return Application.version;"
```

### 2. Execute C# Script File
```bash
unity command eval_file "path/to/script.cs"
```

---

## Helper Scripts & C# Resources

Pre-configured C# scripts and bash/python helpers are available:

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

### Step 4: Live Code Evaluation & Native Commands

```bash
# REPL Code Evaluation
unity command eval "return UnityEngine.SystemInfo.graphicsDeviceName;"

# Native C# Pipeline Command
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

### 1. Command Not Found in `unity command`
- **Cause**: Custom `[CliCommand]` method is not static, or `com.unity.pipeline` is not installed.
- **Fix**: Ensure method is `public static`, uses `[CliCommand]` attribute from `Unity.Pipeline.Commands`, and run `unity pipeline install`.

### 2. `unity command eval` Security Token Required
- **Cause**: Security restrictions on live code evaluation.
- **Fix**: Pass security token parameter or run in automated mode: `unity open <project-path> -- -automated`.

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity Pipeline Package (`com.unity.pipeline`) Manual: https://docs.unity.com/6000/Manual/
- Skill Resources: `resources/Editor/PipelineProfilerCommands.cs`, `resources/Editor/PipelineSettingsCommands.cs`

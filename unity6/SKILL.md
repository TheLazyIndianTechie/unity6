---
name: unity6
description: Automate Unity 6 project initialization, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation, Model Context Protocol (MCP) server integration (unity mcp), editor status monitoring, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, editor setup, project creation, pipeline, build automation, test runner, package installation, MCP, unity mcp, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), Model Context Protocol (`unity mcp`) integration for AI agents, live REPL C# code evaluation (`unity command`), status diagnostics (`unity status`), profiling analysis, and CI/CD workflow integration using the modern `unity` CLI (v1.0.0-beta.3 or later).

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Workflow Overview

The Unity 6 agent pipeline consists of 11 modular phases:

1. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
2. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
3. **Manage Packages & Pipeline** — Install Unity Pipeline package (`com.unity.pipeline`) and manage `Packages/manifest.json` (`unity pipeline install`)
4. **Model Context Protocol (`unity mcp`)** — Configure MCP server and client integration for AI agents (`unity mcp configure antigravity`)
5. **Live Code & Command Execution (`unity command`)** — Trigger commands on connected Editor or Player runtime instances (`unity command <command>`, `unity command --runtime <name>`)
6. **Native Pipeline Commands (`[CliCommand]`)** — Register custom C# Editor methods using `[CliCommand]` and trigger them via terminal
7. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
8. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
9. **Profiling & Optimization Analysis** — Run deep profiler sessions, native memory snapshots, and analyze CPU/GC/draw calls (`scripts/profile_performance.py`)
10. **Log Diagnostics & Cleanup** — Parse `Editor.log` for errors and purge build caches (`scripts/parse_editor_log.py`, `scripts/clean_project.sh`)
11. **Status & Process Control** — Monitor live Editor PIDs, ports, and pipeline status (`unity status`, `unity pipeline list`)

---

## Prerequisites

- **`unity` CLI** v1.0.0-beta.3 or later
  - Install or upgrade: `unity upgrade`
  - Verify: `unity --version`
- **`com.unity.pipeline` Package**: Installed in project via `unity pipeline install`
- **Disk space**: 10–30 GB (only if installing a new editor version)
- **Non-interactive mode required for CI/CD**: Use `--non-interactive`, `--json`, and `--quiet` flags on all commands

---

## Model Context Protocol Integration (`unity mcp`)

The modern `unity` CLI includes native MCP server capabilities for direct AI agent integration:

### 1. Configure Antigravity MCP Server
```bash
unity mcp configure antigravity
```
Writes the MCP server configuration entry directly to `/Users/<user>/.gemini/config/mcp_config.json`.

### 2. Start MCP Stdio Server for Project
```bash
unity mcp --project-path /path/to/MyProject
```

### 3. List Supported MCP Clients
```bash
unity mcp configure --list
```

---

## Native Pipeline Commands & Command Execution (`unity command`)

### 1. Execute Commands on Connected Editor or Player Runtimes
```bash
# List all registered commands on connected Editor
unity command

# Execute a registered command on connected Editor
unity command profile-analyze --platform Mobile

# Execute command on a connected Player runtime process
unity command --runtime MyGamePlayer profile-analyze
```

### 2. Register Custom C# Commands (`[CliCommand]`)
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
}
```

---

## Live Status Monitoring (`unity status`)

Inspect the live state of all connected Unity Editor instances:

```bash
unity status --json
```

Output example:
```json
[
  {
    "port": 50123,
    "project": "MyGame",
    "version": "6000.7.0a3",
    "pid": 45123,
    "state": "Connected"
  }
]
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

### 1. Command Not Found in `unity command`
- **Cause**: Custom `[CliCommand]` method is not static, or `com.unity.pipeline` is not installed.
- **Fix**: Ensure method is `public static`, uses `[CliCommand]` attribute from `Unity.Pipeline.Commands`, and run `unity pipeline install`.

### 2. Editor in Safe Mode (Compilation Errors)
- **Cause**: Project contains C# compilation errors.
- **Fix**: Run `python3 unity6/scripts/parse_editor_log.py <project-path>/Logs/Editor.log` to pinpoint compilation errors.

---

## Reference

- Official Unity CLI Docs: https://docs.unity.com/cli
- Unity Pipeline Package (`com.unity.pipeline`) Manual: https://docs.unity.com/6000/Manual/
- Skill Resources: `resources/Editor/PipelineProfilerCommands.cs`, `resources/Editor/PipelineSettingsCommands.cs`

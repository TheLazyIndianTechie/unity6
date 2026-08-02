---
name: unity6
description: Automate Unity 6 project initialization, environment pre-flight setup, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation (unity command eval), Model Context Protocol (MCP) server integration (unity mcp), editor status monitoring, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, /unity6, setup, doctor, editor setup, project creation, pipeline, build automation, test runner, package installation, MCP, unity mcp, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, environment pre-flight onboarding, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), Model Context Protocol (`unity mcp`) integration for AI agents, live REPL C# code evaluation (`unity command eval`), status diagnostics (`unity status`), profiling analysis, and CI/CD workflow integration using 100% native `unity` CLI commands (v1.0.0-beta.3 or later) without requiring external scripts.

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Slash Commands & Sub-Skill Shortcuts

- **`/unity6`**: Main onboarding check (`unity doctor`, `unity auth status`, `unity license status`) & project pipeline.
- **`/unity6:android-optimize`**: 100% native Android optimization via `unity command eval` (ARM64, ASTC 6x6, Vulkan API).
- **`/unity6:ios-optimize`**: 100% native iOS optimization via `unity command eval` (Metal API, Xcode export, IL2CPP).
- **`/unity6:webgl-optimize`**: 100% native WebGL optimization via `unity command eval` (WASM heap size, WebGPU fallback, Brotli compression).

---

## Pure Native Command Reference Table

Every operation is executed natively via `unity` CLI subcommands or `unity command eval` expressions:

| Feature Area | Native `unity` CLI / `unity command eval` Expression |
| :--- | :--- |
| **Environment Check** | `unity doctor`, `unity auth status`, `unity license status` |
| **Installed Editors** | `unity editors --installed --json` |
| **Project Creation** | `unity projects new <name> --editor-version <ver> --template <id> --non-interactive` |
| **Pipeline Setup** | `unity pipeline install --project-path <path> --non-interactive` |
| **MCP Integration** | `unity mcp configure antigravity` |
| **Live Stats & Profiling** | `unity command eval "return $\"Batches: {UnityEditor.UnityStats.batches}, DrawCalls: {UnityEditor.UnityStats.drawCalls}, RAM: {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong()/1048576}MB\";"` |
| **Memory Snapshot** | `unity command eval "UnityEditor.Profiling.Memory.Experimental.MemoryProfiler.TakeSnapshot(\"Builds/snap.snap\");"` |
| **Compilation Errors** | `unity command eval "return string.Join(\"\n\", UnityEditor.EditorUtility.scriptCompilationErrors);"` |
| **Addressables Build** | `unity command eval "UnityEditor.AddressableAssets.Settings.AddressableAssetSettings.BuildPlayerContent();"` |
| **Android ARM64 Architecture**| `unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"` |
| **Android ASTC Compression** | `unity command eval "EditorUserBuildSettings.androidBuildSubtarget = MobileTextureSubtarget.ASTC;"` |
| **Color Space Setup** | `unity command eval "PlayerSettings.colorSpace = ColorSpace.Linear;"` |
| **EditMode Tests** | `unity test --project-path <path> --test-platform EditMode --test-results <xml> --non-interactive` |
| **Headless Build** | `unity build --project-path <path> --build-target StandaloneOSX --output-path <path> --non-interactive` |

---

## Workflow Overview

The Unity 6 agent pipeline consists of 12 modular phases:

1. **Pre-Flight Environment & Onboarding (`/unity6`)** — Run native diagnostic pre-flight checks (`unity doctor`, `unity auth status`, `unity license status`)
2. **Enumerate Installed Editors** — Detect available Unity editors and architectures (`unity editors --installed --json`)
3. **Create Project & Templates** — Provision new projects from standard or custom templates (`unity projects new`)
4. **Manage Packages & Pipeline** — Install Unity Pipeline package (`com.unity.pipeline`) and manage `Packages/manifest.json` (`unity pipeline install`)
5. **Model Context Protocol (`unity mcp`)** — Configure MCP server and client integration for AI agents (`unity mcp configure antigravity`)
6. **Live Code & Command Execution (`unity command eval`)** — Trigger live C# code directly in connected Editor or Player runtime instances (`unity command eval`, `unity command --runtime <name>`)
7. **Native Pipeline Commands (`[CliCommand]`)** — Register custom C# Editor methods using `[CliCommand]` and trigger them via terminal (`unity command <command-name>`)
8. **Automated Testing** — Execute EditMode/PlayMode test suites and extract XML/JUnit reports (`unity test`)
9. **Headless Build Automation** — Build binaries across target platforms using Build Profiles (`unity build`)
10. **Native Platform Optimizations** — Execute pure native C# evaluation sub-skills (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`)
11. **Log Diagnostics & Refresh** — Query compilation errors live (`unity command eval`) and force database asset refresh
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

## Step-by-Step Instructions

### Step 0: Environment Pre-Flight Checklist & Guided Setup (`/unity6`)

```bash
unity doctor
unity auth status
unity license status
unity editors --installed --json
```

---

### Step 1: Execute Native Platform Optimization via `unity command eval`

```bash
# Android ARM64 Architecture
unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"

# Android ASTC Texture Compression
unity command eval "EditorUserBuildSettings.androidBuildSubtarget = MobileTextureSubtarget.ASTC;"

# Set Color Space to Linear
unity command eval "PlayerSettings.colorSpace = ColorSpace.Linear;"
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

### Step 3: Automated Testing (`unity test`) & Building (`unity build`)

```bash
# Run EditMode Tests
unity test --project-path <path> --test-platform EditMode --test-results TestResults/results.xml --non-interactive

# Build Standalone Binary
unity build --project-path <path> --build-target StandaloneOSX --output-path Builds/OSX/Game.app --non-interactive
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
- Sub-Skills: `unity6-android-optimize`, `unity6-ios-optimize`, `unity6-webgl-optimize`

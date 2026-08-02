---
name: unity6
description: Automate Unity 6 project initialization, environment pre-flight setup, package management, headless builds, automated testing, native pipeline C# commands ([CliCommand]), live REPL code evaluation (unity command eval), Model Context Protocol (MCP) server integration (unity mcp), editor status monitoring, and editor pipeline management with the Unity CLI. Use whenever the user mentions Unity, /unity6, /unity6:android, /unity6:android-optimize, /unity6:ios, /unity6:ios-optimize, /unity6:webgl, /unity6:webgl-optimize, /unity6:scene, /unity6:asset, /unity6:playmode, /unity6:package, /unity6:shader, setup, doctor, editor setup, project creation, pipeline, build automation, test runner, package installation, MCP, unity mcp, CliCommand, profiling, or agent workflows involving Unity Editor management.
---

# Unity 6 Automation & CLI Guide (Modern `unity` CLI & `com.unity.pipeline`)

## What This Skill Does

Automates end-to-end Unity 6 project initialization, environment pre-flight onboarding, dependency management, automated test execution, headless build automation, native `com.unity.pipeline` C# command execution (`[CliCommand]`), Model Context Protocol (`unity mcp`) integration for AI agents, live REPL C# code evaluation (`unity command eval`), status diagnostics (`unity status`), profiling analysis, and CI/CD workflow integration using 100% native `unity` CLI commands (v1.0.0-beta.3 or later) without requiring external scripts.

**Beta Notice**

The `unity` CLI and `com.unity.pipeline` package are currently in beta (v1.0.0-beta.3). Output formats, flag names, and exit codes may change between releases. If a command fails unexpectedly, update the CLI with `unity upgrade` and check the official Unity CLI documentation for the current API.

---

## Slash Commands & Sub-Skill Matrix (`unity command eval`)

Execute specialized sub-workflows via colon-delimited sub-commands or dashed sub-skills:

| Sub-Command / Skill | Target Workflow | Pure Native `unity command eval` Expression |
| :--- | :--- | :--- |
| **`/unity6`** | Environment Onboarding | `unity doctor && unity auth status && unity license status` |
| **`/unity6:scene`** | Scene & Object Control | `unity command eval "return UnityEngine.SceneManagement.SceneManager.GetActiveScene().name;"` |
| **`/unity6:asset`** | AssetDatabase Operations | `unity command eval "UnityEditor.AssetDatabase.Refresh(ImportAssetOptions.ForceUpdate);"` |
| **`/unity6:playmode`** | Live PlayMode Control | `unity command eval "UnityEditor.EditorApplication.isPlaying = true;"` |
| **`/unity6:package`** | PackageManager Control | `unity command eval "UnityEditor.PackageManager.Client.Add(\"com.unity.inputsystem\");"` |
| **`/unity6:shader`** | Shader Variant Stripping| `unity command eval "return UnityEditor.ShaderUtil.GetShaderGlobalKeywords();"` |
| **`/unity6:android-optimize`** (or `/unity6:android`) | Android Target Setup | `unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"` |
| **`/unity6:ios-optimize`** (or `/unity6:ios`) | iOS Metal / IL2CPP Setup| `unity command eval "PlayerSettings.SetScriptingBackend(BuildTargetGroup.iOS, ScriptingImplementation.IL2CPP);"` |
| **`/unity6:webgl-optimize`** (or `/unity6:webgl`) | WebGL WASM / Brotli Setup| `unity command eval "PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.WebGL, ManagedStrippingLevel.High);"` |

---

## Complete `unity command eval` Category Guide

### 1. Scene & GameObject Manipulation (`/unity6:scene`)
Query active scene name:
```bash
unity command eval "return UnityEngine.SceneManagement.SceneManager.GetActiveScene().name;"
```
Save open scenes:
```bash
unity command eval "UnityEditor.SceneManagement.EditorSceneManager.SaveOpenScenes();"
```
Count GameObjects by Tag:
```bash
unity command eval "return GameObject.FindGameObjectsWithTag(\"Player\").Length;"
```

---

### 2. AssetDatabase & BuildPipeline (`/unity6:asset`)
Force AssetDatabase Refresh:
```bash
unity command eval "UnityEditor.AssetDatabase.Refresh(ImportAssetOptions.ForceUpdate);"
```
Find all Material assets:
```bash
unity command eval "return UnityEditor.AssetDatabase.FindAssets(\"t:Material\").Length;"
```
Build Asset Bundles:
```bash
unity command eval "UnityEditor.BuildPipeline.BuildAssetBundles(\"Builds/Bundles\", BuildAssetBundleOptions.None, BuildTarget.StandaloneOSX);"
```

---

### 3. Editor PlayMode Controls (`/unity6:playmode`)
Start PlayMode:
```bash
unity command eval "UnityEditor.EditorApplication.isPlaying = true;"
```
Pause PlayMode:
```bash
unity command eval "UnityEditor.EditorApplication.isPaused = true;"
```
Step PlayMode frame:
```bash
unity command eval "UnityEditor.EditorApplication.Step();"
```
Stop PlayMode:
```bash
unity command eval "UnityEditor.EditorApplication.isPlaying = false;"
```

---

### 4. Package Manager Automation (`/unity6:package`)
Add Unity Package live:
```bash
unity command eval "UnityEditor.PackageManager.Client.Add(\"com.unity.inputsystem\");"
```
Remove Unity Package:
```bash
unity command eval "UnityEditor.PackageManager.Client.Remove(\"com.unity.2d.sprite\");"
```

---

### 5. Live Memory & Profiling Stats
Query DrawCalls, Batches, and RAM allocations:
```bash
unity command eval "return $\"Batches: {UnityEditor.UnityStats.batches}, DrawCalls: {UnityEditor.UnityStats.drawCalls}, RAM: {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong()/1048576}MB\";"
```
Take Native Memory Snapshot:
```bash
unity command eval "UnityEditor.Profiling.Memory.Experimental.MemoryProfiler.TakeSnapshot(\"Builds/snap.snap\");"
```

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
10. **Native Platform & Feature Sub-Skills** — Execute pure native C# evaluation sub-skills (`/unity6:scene`, `/unity6:asset`, `/unity6:playmode`, `/unity6:package`, `/unity6:android-optimize`, `/unity6:android`)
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

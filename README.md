# Unity6 Skill

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, environment pre-flight onboarding, package management, native `com.unity.pipeline` C# command registration (`[CliCommand]`), Model Context Protocol (`unity mcp`) server integration, live Editor status monitoring (`unity status`), test runner execution, build automation, profiling, and CI/CD workflows using the modern `unity` CLI.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Features

✅ **Pre-Flight Environment Onboarding (`/unity6` / `scripts/guided_setup.sh`)** — 6-stage interactive onboarding check for CLI, account auth, license, editors, and doctor diagnostics  
✅ **Editor Management** — List and detect installed Unity 6 editors (`unity editors --installed --json`)  
✅ **Project Creation** — Provision projects with template selection (URP, 2D, HDRP)  
✅ **Pipeline & Package Setup** — Install Unity Pipeline package & manage `Packages/manifest.json`  
✅ **Model Context Protocol (`unity mcp`)** — Configure native MCP server for Antigravity, Claude, and agent clients (`unity mcp configure antigravity`)  
✅ **Command Execution (`unity command`)** — Trigger native commands on connected Editor or Player runtime processes (`--runtime <name>`)  
✅ **Native `[CliCommand]` Attributes** — Expose C# static methods as terminal commands via `Unity.Pipeline.Commands`  
✅ **Live Status Monitoring (`unity status`)** — Inspect connected Editor PIDs, ports, and project states  
✅ **Automated Testing** — Run EditMode & PlayMode unit/integration test suites (`unity test`)  
✅ **Headless Build Automation** — Build binaries across targets (macOS, Windows, Android, iOS, WebGL) (`unity build`)  
✅ **Profiling & Optimization** — Native memory snapshots (`unity command profile-snapshot`) and profiler log analysis  
✅ **Log Diagnostics & Parsing** — Extract errors, warnings, and Safe Mode triggers from `Editor.log` (`scripts/parse_editor_log.py`)  
✅ **Cache & Lock Cleanup** — Purge temporary caches and lockfiles (`scripts/clean_project.sh`)  
✅ **CI/CD Templates** — Reusable GitHub Actions workflow for PR testing & release packaging (`templates/unity-ci.yml`)  

## Quick Start

### 1. Interactive Onboarding & Environment Check
```bash
# Run interactive onboarding check (or type /unity6)
./unity6/scripts/guided_setup.sh
```

### 2. MCP Configuration & Command Execution
```bash
# Configure Antigravity MCP Server
unity mcp configure antigravity

# Check live Editor connection status
unity status --json

# Invoke custom C# method registered with [CliCommand]
unity command profile-analyze --platform Mobile
```

### 3. Helper Scripts
```bash
# Bootstrap new URP project
./unity6/scripts/bootstrap_project.sh MyGame ~/Projects 6000.7.0a3 com.unity.template.urp-blank

# Run EditMode unit tests
./unity6/scripts/run_tests.sh ~/Projects/MyGame EditMode TestResults/results.xml

# Build Standalone macOS binary
./unity6/scripts/build_project.sh ~/Projects/MyGame StandaloneOSX Builds/OSX/MyGame.app
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, pre-flight environment checks, `/unity6` onboarding, MCP setup, native `[CliCommand]` attributes, `unity command` options, build targets, and CI/CD best practices.

## License

MIT — See [LICENSE](LICENSE) for details

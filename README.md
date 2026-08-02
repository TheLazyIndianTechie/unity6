# Unity6 Skill & Sub-Skill Suite

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, environment pre-flight onboarding (`/unity6`), 100% native `unity command eval` platform optimizations (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`), package management, native `com.unity.pipeline` C# commands (`[CliCommand]`), Model Context Protocol (`unity mcp`), test runner execution, build automation, profiling, and CI/CD workflows using the modern `unity` CLI.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Modular Skill & Sub-Skill Suite (100% Native `unity command eval`)

| Command / Sub-Skill | Pure Native `unity command eval` / `unity` CLI Invocation |
| :--- | :--- |
| **`/unity6`** | Environment diagnostic check (`unity doctor`, `unity auth status`, `unity license status`) & full project lifecycle |
| **`/unity6:android-optimize`** | `unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"` |
| **`/unity6:ios-optimize`** | `unity command eval "PlayerSettings.SetScriptingBackend(BuildTargetGroup.iOS, ScriptingImplementation.IL2CPP);"` |
| **`/unity6:webgl-optimize`** | `unity command eval "PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.WebGL, ManagedStrippingLevel.High);"` |

## Quick Start

### 1. Pure Native Platform Optimizations (`unity command eval`)
```bash
# Android ARM64 Target Architecture
unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"

# Android ASTC Texture Compression
unity command eval "EditorUserBuildSettings.androidBuildSubtarget = MobileTextureSubtarget.ASTC;"

# Set Color Space to Linear
unity command eval "PlayerSettings.colorSpace = ColorSpace.Linear;"
```

### 2. Native CLI Commands & MCP Configuration
```bash
# Configure Antigravity MCP Server
unity mcp configure antigravity

# Check live Editor connection status
unity status --json

# Invoke custom C# method registered with [CliCommand]
unity command profile-analyze --platform Mobile
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, native `unity command eval` expressions, sub-skill optimization guides, MCP setup, and CI/CD best practices.

## License

MIT — See [LICENSE](LICENSE) for details

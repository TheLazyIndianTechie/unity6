# Unity6 Skill & Sub-Skill Suite

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, environment pre-flight onboarding (`/unity6`), 100% native `unity command eval` feature sub-skills (`/unity6:scene`, `/unity6:asset`, `/unity6:playmode`, `/unity6:package`, `/unity6:android-optimize`), package management, native `com.unity.pipeline` C# commands (`[CliCommand]`), Model Context Protocol (`unity mcp`), test runner execution, build automation, profiling, and CI/CD workflows using 100% native `unity` CLI commands.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Pure Native `unity command eval` Sub-Skill Suite

| Sub-Command / Skill | Purpose & Target Workflow | Pure Native `unity command eval` Expression |
| :--- | :--- | :--- |
| **`/unity6`** | Environment Onboarding | `unity doctor && unity auth status && unity license status` |
| **`/unity6:scene`** | Scene & Object Control | `unity command eval "return UnityEngine.SceneManagement.SceneManager.GetActiveScene().name;"` |
| **`/unity6:asset`** | AssetDatabase Operations | `unity command eval "UnityEditor.AssetDatabase.Refresh(ImportAssetOptions.ForceUpdate);"` |
| **`/unity6:playmode`** | Live PlayMode Control | `unity command eval "UnityEditor.EditorApplication.isPlaying = true;"` |
| **`/unity6:package`** | PackageManager Control | `unity command eval "UnityEditor.PackageManager.Client.Add(\"com.unity.inputsystem\");"` |
| **`/unity6:android-optimize`**| Android Target Setup | `unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"` |
| **`/unity6:ios-optimize`** | iOS Metal / IL2CPP Setup | `unity command eval "PlayerSettings.SetScriptingBackend(BuildTargetGroup.iOS, ScriptingImplementation.IL2CPP);"` |
| **`/unity6:webgl-optimize`** | WebGL WASM / Brotli Setup | `unity command eval "PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.WebGL, ManagedStrippingLevel.High);"` |

## Quick Start

### 1. Pure Native Scene & Asset Controls (`unity command eval`)
```bash
# Query active scene name
unity command eval "return UnityEngine.SceneManagement.SceneManager.GetActiveScene().name;"

# Force AssetDatabase refresh
unity command eval "UnityEditor.AssetDatabase.Refresh(ImportAssetOptions.ForceUpdate);"

# Start Editor PlayMode
unity command eval "UnityEditor.EditorApplication.isPlaying = true;"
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

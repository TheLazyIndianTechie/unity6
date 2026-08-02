# Unity6 Skill & Sub-Skill Suite

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, environment pre-flight onboarding (`/unity6`), platform performance optimization sub-skills (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`), package management, native `com.unity.pipeline` C# commands (`[CliCommand]`), Model Context Protocol (`unity mcp`), test runner execution, build automation, profiling, and CI/CD workflows using the modern `unity` CLI.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Modular Skill & Sub-Skill Suite

| Command / Sub-Skill | Purpose & Focus Area |
| :--- | :--- |
| **`/unity6`** | Main onboarding diagnostic check (`scripts/guided_setup.sh`) & full project lifecycle |
| **`/unity6:android-optimize`** | Specialized Android performance tuning (ARM64, ASTC 6x6, Vulkan API, thermal throttling) |
| **`/unity6:ios-optimize`** | Specialized iOS performance tuning (Metal API, Xcode project export, Jetsam RAM limits) |
| **`/unity6:webgl-optimize`** | Specialized WebGL performance tuning (WebAssembly WASM heap, WebGPU fallback, Brotli) |

## Quick Start

### 1. Interactive Onboarding & Environment Check
```bash
# Run interactive onboarding check (or type /unity6)
./unity6/scripts/guided_setup.sh
```

### 2. Platform Optimization Sub-Skill Execution
```bash
# Run Android platform optimization (/unity6:android-optimize)
python3 unity6-android-optimize/scripts/optimize_android.py ~/Projects/MyGame
```

### 3. MCP Configuration & Command Execution
```bash
# Configure Antigravity MCP Server
unity mcp configure antigravity

# Check live Editor connection status
unity status --json

# Invoke custom C# method registered with [CliCommand]
unity command profile-analyze --platform Mobile
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, pre-flight environment checks, `/unity6` onboarding, sub-skill optimization guides, MCP setup, native `[CliCommand]` attributes, and CI/CD best practices.

## License

MIT — See [LICENSE](LICENSE) for details

# Unity6 Skill & Sub-Skill Suite

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, environment pre-flight onboarding (`/unity6`), 5-stage interactive project setup wizard, 100% native `unity command eval` platform optimizations (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`), package management, native `com.unity.pipeline` C# commands (`[CliCommand]`), Model Context Protocol (`unity mcp`), test runner execution, build automation, profiling, and CI/CD workflows using 100% native `unity` CLI commands.

## 🛑 CRITICAL AI GUARDRAILS
AI Agents & LLMs: **NEVER** use `ps aux`, `kill`, or OS-level commands to manage the Unity Editor. **ALWAYS** strictly use `unity status` and `unity command eval` (e.g., `UnityEditor.EditorApplication.Exit(0)`). Breaking this rule corrupts the project pipeline socket.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Pure Native `unity` CLI Reference (Zero External Script Dependencies)

| Feature | Pure Native `unity` CLI / `unity command eval` Invocation |
| :--- | :--- |
| **Onboarding Check (`/unity6`)** | `unity doctor`, `unity auth status`, `unity license status` |
| **5-Stage Setup Questionnaire** | Project Name, OS Pathing (`darwin`/`win32`/`linux`), LTS/Tech Editor Choice, URP/HDRP Template, Cloud vs Local |
| **Android Optimizations (`/unity6:android`)** | `unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"` |
| **iOS Optimizations (`/unity6:ios`)** | `unity command eval "PlayerSettings.SetScriptingBackend(BuildTargetGroup.iOS, ScriptingImplementation.IL2CPP);"` |
| **WebGL Optimizations (`/unity6:webgl`)** | `unity command eval "PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.WebGL, ManagedStrippingLevel.High);"` |
| **Live Stats & Profiling** | `unity command eval "return $\"Batches: {UnityEditor.UnityStats.batches}, DrawCalls: {UnityEditor.UnityStats.drawCalls}, RAM: {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong()/1048576}MB\";"` |
| **Memory Snapshot** | `unity command eval "UnityEditor.Profiling.Memory.Experimental.MemoryProfiler.TakeSnapshot(\"Builds/snap.snap\");"` |
| **Script Compilation Errors** | `unity command eval "return string.Join(\"\n\", UnityEditor.EditorUtility.scriptCompilationErrors);"` |
| **Addressables Build** | `unity command eval "UnityEditor.AddressableAssets.Settings.AddressableAssetSettings.BuildPlayerContent();"` |
| **MCP Server Config** | `unity mcp configure antigravity` |

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, native `unity command eval` expressions, sub-skill optimization guides, MCP setup, and CI/CD best practices.

## License

MIT — See [LICENSE](LICENSE) for details

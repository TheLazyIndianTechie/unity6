---
name: unity6-ios-optimize
description: Specialized Unity 6 sub-skill for iOS platform performance optimization using native unity CLI and unity command eval. Use when the user requests iOS performance tuning, /unity6:ios, /unity6:ios-optimize, /unity6-ios-optimize, Metal graphics API, Xcode project export, or Apple Silicon memory constraints.
---

# Unity 6 iOS Pure Native Optimization Guide (`/unity6:ios-optimize` / `/unity6:ios`)

## What This Sub-Skill Does

Provides 100% native iOS performance tuning, Xcode project export configuration, Metal rendering setup, and memory optimization directly via `unity command eval` and `unity build`.

---

## Sub-Skill Triggers
- **`/unity6:ios`**
- **`/unity6:ios-optimize`**
- **`/unity6-ios-optimize`**

---

## Pure Native `unity command eval` Commands

### 1. Set Metal Graphics API & IL2CPP Backend
```bash
unity command eval "PlayerSettings.SetScriptingBackend(BuildTargetGroup.iOS, ScriptingImplementation.IL2CPP);"
```

### 2. Set Active Color Space to Linear
```bash
unity command eval "PlayerSettings.colorSpace = ColorSpace.Linear;"
```

### 3. Query Active Memory Usage
```bash
unity command eval "return $\"Mono Heap: {UnityEngine.Profiling.Profiler.GetMonoHeapSizeLong() / 1048576}MB\";"
```

---

## Native Build Command

```bash
unity build \
  --project-path <project-path> \
  --build-target iOS \
  --output-path Builds/iOS \
  --non-interactive
```

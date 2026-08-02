---
name: unity6-android-optimize
description: Specialized Unity 6 sub-skill for Android platform performance optimization using native unity CLI and unity command eval. Use when the user requests Android performance tuning, /unity6:android, /unity6:android-optimize, /unity6-android-optimize, ASTC texture compression, ARM64 architecture, Vulkan graphics API, or mobile battery/thermal optimization.
---

# Unity 6 Android Pure Native Optimization Guide (`/unity6:android-optimize` / `/unity6:android`)

## What This Sub-Skill Does

Provides 100% native Android performance tuning, build configuration, and optimization automation directly via `unity command eval` and `unity build` without requiring external Python or shell scripts.

---

## Sub-Skill Triggers
- **`/unity6:android`**
- **`/unity6:android-optimize`**
- **`/unity6-android-optimize`**

---

## Pure Native `unity command eval` Commands

Execute these C# expressions directly in the running Editor via `unity command eval`:

### 1. Set Target Architecture to ARM64
```bash
unity command eval "PlayerSettings.Android.targetArchitectures = AndroidArchitecture.ARM64;"
```

### 2. Set ASTC Texture Compression
```bash
unity command eval "EditorUserBuildSettings.androidBuildSubtarget = MobileTextureSubtarget.ASTC;"
```

### 3. Set Color Space to Linear
```bash
unity command eval "PlayerSettings.colorSpace = ColorSpace.Linear;"
```

### 4. Query Allocated RAM & Memory Footprint
```bash
unity command eval "return $\"Allocated RAM: {UnityEngine.Profiling.Profiler.GetTotalAllocatedMemoryLong() / 1048576}MB, Mono Heap: {UnityEngine.Profiling.Profiler.GetMonoHeapSizeLong() / 1048576}MB\";"
```

---

## Native Build Command

```bash
unity build \
  --project-path <project-path> \
  --build-target Android \
  --output-path Builds/Android/MyGame.apk \
  --non-interactive
```

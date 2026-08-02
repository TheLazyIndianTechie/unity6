---
name: unity6-android-optimize
description: Specialized Unity 6 sub-skill for Android platform performance optimization. Use when the user requests Android-specific performance tuning, /unity6:android-optimize, /unity6-android-optimize, ASTC texture compression, ARM64 architecture, Vulkan graphics API, or mobile battery/thermal optimization.
---

# Unity 6 Android Optimization Guide (`/unity6:android-optimize`)

## What This Sub-Skill Does

Provides specialized Android performance tuning, build configuration, and optimization automation for Unity 6 mobile titles.

---

## Sub-Skill Triggers
- **`/unity6:android-optimize`**
- **`/unity6-android-optimize`**

---

## Key Android Optimizations

1. **Target Architecture**: Enforce **ARM64** (`AndroidTargetArchitectures: 2`) for 64-bit Google Play compliance and CPU performance.
2. **Texture Compression**: Use **ASTC 6x6** or **ASTC 8x8** for optimal VRAM memory footprint and GPU rendering speeds.
3. **Graphics APIs**: Prioritize **Vulkan** with fallback to **OpenGLES3**.
4. **Thermal Throttling & Battery**: Limit target framerate to **60 FPS** (`Application.targetFrameRate = 60`) to avoid mobile device overheating.
5. **Garbage Collection**: Maintain **0B GC Allocations** per frame loop to prevent mobile stuttering.

---

## Prerequisites

- **Unity 6 Editor** with **Android Build Support** module installed (`unity install-modules -m android`)
- **Android NDK/SDK**: Configured in Unity Editor settings

---

## Step-by-Step Instructions

### Step 1: Run Android Optimization Script

```bash
python3 unity6-android-optimize/scripts/optimize_android.py <project-path>
```

### Step 2: Build Android APK / AAB Headlessly

```bash
unity build \
  --project-path <project-path> \
  --build-target Android \
  --output-path Builds/Android/MyGame.apk \
  --non-interactive
```

---

## Error Scenarios

### 1. Build Failed: Android Module Not Installed
- **Fix**: Run `unity install-modules -m android -e 6000.7.0a3` to install Android Build Support.

### 2. Google Play 64-bit Compliance Warning
- **Fix**: Run `python3 unity6-android-optimize/scripts/optimize_android.py <project-path>` to force ARM64 architecture.

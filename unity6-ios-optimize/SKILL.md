---
name: unity6-ios-optimize
description: Specialized Unity 6 sub-skill for iOS platform performance optimization. Use when the user requests iOS-specific performance tuning, /unity6:ios-optimize, /unity6-ios-optimize, Metal graphics API, Xcode project export, or Apple Silicon memory constraints.
---

# Unity 6 iOS Optimization Guide (`/unity6:ios-optimize`)

## What This Sub-Skill Does

Provides specialized iOS performance tuning, Xcode project export configuration, Metal rendering setup, and memory optimization for Unity 6 Apple devices.

---

## Sub-Skill Triggers
- **`/unity6:ios-optimize`**
- **`/unity6-ios-optimize`**

---

## Key iOS Optimizations

1. **Graphics API**: Force **Metal** rendering API.
2. **Scripting Backend**: Enforce **IL2CPP** for high performance on iOS ARM64.
3. **Texture Compression**: Use **ASTC 4x4 / 6x6** for iOS Retina displays.
4. **Memory Management**: Enforce strict RAM budgets (< 1.5 GB) to prevent iOS `Jetsam` out-of-memory process kills.

---

## Step-by-Step Instructions

### Build iOS Xcode Project Headlessly

```bash
unity build \
  --project-path <project-path> \
  --build-target iOS \
  --output-path Builds/iOS \
  --non-interactive
```

---

## Error Scenarios

### 1. Build Failed: iOS Module Not Installed
- **Fix**: Run `unity install-modules -m ios` to install iOS Build Support.

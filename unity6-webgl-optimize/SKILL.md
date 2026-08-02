---
name: unity6-webgl-optimize
description: Specialized Unity 6 sub-skill for WebGL platform performance optimization using native unity CLI and unity command eval. Use when the user requests WebGL performance tuning, /unity6:webgl, /unity6:webgl-optimize, /unity6-webgl-optimize, WebAssembly (WASM), WebGPU, WebGL memory heap, or Brotli compression.
---

# Unity 6 WebGL Pure Native Optimization Guide (`/unity6:webgl-optimize` / `/unity6:webgl`)

## What This Sub-Skill Does

Provides 100% native WebGL performance tuning, WebAssembly (WASM) heap size configuration, Code Stripping Level setup, and WebGPU graphics API configuration directly via `unity command eval` and `unity build`.

---

## Sub-Skill Triggers
- **`/unity6:webgl`**
- **`/unity6:webgl-optimize`**
- **`/unity6-webgl-optimize`**

---

## Pure Native `unity command eval` Commands

### 1. Set High Code Stripping Level
```bash
unity command eval "PlayerSettings.SetManagedStrippingLevel(BuildTargetGroup.WebGL, ManagedStrippingLevel.High);"
```

### 2. Set WebGL Compression Format to Brotli
```bash
unity command eval "PlayerSettings.WebGL.compressionFormat = WebGLCompressionFormat.Brotli;"
```

---

## Native Build Command

```bash
unity build \
  --project-path <project-path> \
  --build-target WebGL \
  --output-path Builds/WebGL \
  --non-interactive
```

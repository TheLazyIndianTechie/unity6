---
name: unity6-webgl-optimize
description: Specialized Unity 6 sub-skill for WebGL platform performance optimization. Use when the user requests WebGL-specific performance tuning, /unity6:webgl-optimize, /unity6-webgl-optimize, WebAssembly (WASM), WebGPU, WebGL memory heap, or Brotli compression.
---

# Unity 6 WebGL Optimization Guide (`/unity6:webgl-optimize`)

## What This Sub-Skill Does

Provides specialized WebGL performance tuning, WebAssembly (WASM) heap size configuration, Code Stripping Level setup, and WebGPU graphics API configuration for Unity 6 web browser builds.

---

## Sub-Skill Triggers
- **`/unity6:webgl-optimize`**
- **`/unity6-webgl-optimize`**

---

## Key WebGL Optimizations

1. **Initial Memory Heap**: Set `INITIAL_MEMORY` to 256MB / 512MB to avoid browser allocation crashes.
2. **Code Stripping**: Set Engine Stripping Level to **High** to minimize `.wasm` binary size.
3. **Compression**: Enable **Brotli** or **Gzip** compression for fast web downloads.
4. **Graphics API**: WebGL 2.0 with WebGPU fallback in Unity 6.

---

## Step-by-Step Instructions

### Build WebGL Binary Headlessly

```bash
unity build \
  --project-path <project-path> \
  --build-target WebGL \
  --output-path Builds/WebGL \
  --non-interactive
```

---

## Error Scenarios

### 1. Build Failed: WebGL Module Not Installed
- **Fix**: Run `unity install-modules -m webgl` to install WebGL Build Support.

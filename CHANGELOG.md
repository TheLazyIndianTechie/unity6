# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.8.0] - 2026-08-02

### Added
- 📱 **Modular Sub-Skill Architecture (`/unity6:sub-command`)** — Created specialized platform optimization sub-skills:
  - `unity6-android-optimize` (`/unity6:android-optimize`): Android ARM64, ASTC 6x6 texture compression, Vulkan API, and thermal throttling setup.
  - `unity6-ios-optimize` (`/unity6:ios-optimize`): Metal API rendering, Xcode export, and Jetsam RAM limit handling.
  - `unity6-webgl-optimize` (`/unity6:webgl-optimize`): WebAssembly (WASM) heap size, WebGPU fallback, and Brotli compression.

## [1.7.0] - 2026-08-02

### Added
- ⚡ **`/unity6` Onboarding Shortcut** — Documented `/unity6` as the primary interactive onboarding entry point to run pre-flight diagnostics, evaluate missing dependencies, and guide project creation.

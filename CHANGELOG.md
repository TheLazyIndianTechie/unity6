# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.9.0] - 2026-08-02

### Added
- ⚡ **100% Pure Native `unity command eval` Architecture** — Refactored all platform sub-skills (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`) and settings configurations to execute live native C# Editor expressions directly via `unity command eval` without requiring external Python or shell scripts.

## [1.8.0] - 2026-08-02

### Added
- 📱 **Modular Sub-Skill Architecture (`/unity6:sub-command`)** — Created specialized platform optimization sub-skills.

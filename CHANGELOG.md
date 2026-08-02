# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.0.0] - 2026-08-02

### Changed / Refactored
- 💥 **Major Architecture Refactor (Zero External Script Dependencies)** — Fully refactored all features (onboarding diagnostics, addressables build, log compilation error checking, performance profiling, project cleanup, and platform sub-skills) to execute 100% natively via `unity` CLI subcommands (`unity doctor`, `unity auth status`, `unity license status`) and live REPL C# expressions (`unity command eval`). Removed redundant external `.py` and `.sh` scripts.

## [1.9.0] - 2026-08-02

### Added
- ⚡ **100% Pure Native `unity command eval` Architecture** — Refactored all platform sub-skills (`/unity6:android-optimize`, `/unity6:ios-optimize`, `/unity6:webgl-optimize`) and settings configurations to execute live native C# Editor expressions directly via `unity command eval` without requiring external Python or shell scripts.

# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.1.0] - 2026-08-02

### Added
- 🎮 **Comprehensive `unity command eval` Sub-Skill Suite** — Planned and documented specialized sub-skills for live Editor REPL evaluation:
  - `/unity6:scene`: Scene loading, object query, and scene saving.
  - `/unity6:asset`: AssetDatabase refresh, asset search, and AssetBundle building.
  - `/unity6:playmode`: Editor PlayMode control (start, pause, step, stop).
  - `/unity6:package`: Live PackageManager package installation and removal.
  - `/unity6:shader`: Shader global keywords inspection and variant compilation error clearing.

## [2.0.0] - 2026-08-02

### Changed / Refactored
- 💥 **Major Architecture Refactor (Zero External Script Dependencies)** — Fully refactored all features to execute 100% natively via `unity` CLI subcommands and live REPL C# expressions (`unity command eval`).

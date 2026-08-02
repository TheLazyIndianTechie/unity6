# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.3.0] - 2026-08-02

### Added
- 🛑 **Critical AI Guardrails** — Added strict process management guardrails forbidding AI models from using OS-level commands (`ps aux`, `kill`, `open -a`) to manage the Unity Editor, enforcing 100% reliance on `unity status` and `unity command eval`.


## [2.2.0] - 2026-08-02

### Added
- 🧙‍♂️ **5-Stage Interactive Setup Questionnaire (`/unity6`)** — Implemented guided post-pre-flight setup wizard covering:
  - Stage 1: Project Naming & OS Path Resolution (`darwin`, `win32`, `linux`).
  - Stage 2: Editor Version Decision Matrix (Installed vs. `unity releases --lts` vs. `unity releases --stream tech`).
  - Stage 3: Render Pipeline & Template Selection (URP 3D, URP 2D, HDRP, 3D Core).
  - Stage 4: Unity Cloud Linking (`unity cloud project`) vs. Local-Only Mode.
  - Stage 5: Unity Pipeline Package Bootstrap (`unity pipeline install`).

## [2.1.0] - 2026-08-02

### Added
- 🎮 **Comprehensive `unity command eval` Sub-Skill Suite** — Planned and documented specialized sub-skills for live Editor REPL evaluation (`/unity6:scene`, `/unity6:asset`, `/unity6:playmode`, `/unity6:package`, `/unity6:shader`).

# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.2.0] - 2026-08-02

### Added
- 🔍 **Editor Log Parser & Diagnostics (`scripts/parse_editor_log.py`)** — Automated parsing of `Editor.log` to extract errors, warnings, stack traces, and Safe Mode triggers in JSON or text format.
- 🧹 **Project Clean & Cache Purge (`scripts/clean_project.sh`)** — Utility to clear `Temp/`, `Logs/`, `obj/`, lockfiles, and `Library/`.
- 📦 **Addressables Builder (`scripts/build_addressables.sh`)** — Headless execution of Addressable asset bundle builds.
- ⚙️ **Project Settings Configurator (`scripts/configure_settings.py`)** — Script to configure Active Color Space (Linear/Gamma) and graphics settings.
- 🤖 **CI/CD Workflow Template (`templates/unity-ci.yml`)** — Reusable GitHub Actions workflow for PR test runs and release build packaging.

## [1.1.0] - 2026-08-02

### Added
- 🚀 **Build Automation (`unity build`)** — Complete instructions & flags for building binaries across targets (macOS, Windows, Android, iOS, WebGL, Server)
- 🧪 **Automated Testing Workflows (`unity test`)** — Support for EditMode & PlayMode test execution, filtering, and XML test results reporting
- 📦 **Package & Dependency Management** — Instructions for managing dependencies in `Packages/manifest.json` and via CLI
- 🛠️ **Executable Helper Scripts (`scripts/`)**:
  - `scripts/bootstrap_project.sh`: Automated project creation & verification
  - `scripts/build_project.sh`: Automated headless build runner
  - `scripts/run_tests.sh`: Automated test runner with pass/fail evaluation
- 📋 **Expanded Evaluation Cases** — Added evals for EditMode tests, PlayMode tests, standalone builds, and package management in `unity6/evals/evals.json`

## [1.0.0] - 2024-08-02

### Added
- ✅ 4-step workflow: detect editors → create project → install pipeline → verify

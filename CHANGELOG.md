# Changelog

All notable changes to the unity6 skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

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
- ⚡ **Process Control & Troubleshooting** — PID monitoring, safe process termination (`kill -15`), and `Temp/UnityLockfile` cleanup guidelines

## [1.0.0] - 2024-08-02

### Added
- ✅ 4-step workflow: detect editors → create project → install pipeline → verify
- ✅ URP, 2D, and other template support
- ✅ Multi-platform support (macOS, Windows, Linux)
- ✅ CI/CD ready with `--non-interactive` flags
- ✅ Comprehensive error handling and recovery guidance
- ✅ Test cases and assertions for validation
- ✅ Full documentation in SKILL.md

### Features
- Editor version detection and listing
- Project creation with template selection
- Pipeline package installation
- Multi-stage verification (manifest check → editor launch → pipeline status)
- Error scenarios: editor not installed, invalid paths, license activation
- Safe Mode detection for compilation errors

### Tested On
- Unity CLI v1.0.0-beta.3
- macOS arm64 (Apple Silicon)
- Unity 6.7.0a3

---

## Versioning

### Semantic Versioning
- **Major (1.0.0 → 2.0.0)** — Breaking changes to workflow or commands
- **Minor (1.0.0 → 1.1.0)** — New features, new error handling
- **Patch (1.0.0 → 1.0.1)** — Bug fixes, documentation updates

### Release Process
1. Update version in CHANGELOG.md
2. Tag commit with version: `git tag v1.x.x`
3. Push tags: `git push --tags`
4. GitHub Releases automatically created from tags

---

## Notes for Contributors

When adding features or fixes:
- Document changes in Unreleased section
- Link to related issues (#123)
- Include testing notes
- Update SKILL.md if command format changes

See [CONTRIBUTING.md](.github/CONTRIBUTING.md) for more details.

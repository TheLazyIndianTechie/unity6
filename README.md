# Unity6 Skill

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, package management, test runner execution, build automation, profiling & optimization analysis, log diagnostics, addressables content builds, and CI/CD workflows using the modern `unity` CLI.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Features

✅ **Editor Management** — List and detect installed Unity 6 editors (`unity editors --installed --json`)  
✅ **Project Creation** — Provision projects with template selection (URP, 2D, HDRP)  
✅ **Pipeline & Package Setup** — Install Unity Pipeline package & manage `Packages/manifest.json`  
✅ **Automated Testing** — Run EditMode & PlayMode unit/integration test suites (`unity test`)  
✅ **Headless Build Automation** — Build binaries across targets (macOS, Windows, Android, iOS, WebGL) (`unity build`)  
✅ **Profiling & Optimization** — Analyze CPU frame times, GC allocations, and draw calls against platform budgets (`scripts/profile_performance.py`)  
✅ **Addressables Automation** — Build live-ops content bundles headlessly (`scripts/build_addressables.sh`)  
✅ **Log Diagnostics & Parsing** — Extract errors, warnings, and Safe Mode triggers from `Editor.log` (`scripts/parse_editor_log.py`)  
✅ **Cache & Lock Cleanup** — Purge temporary caches and lockfiles (`scripts/clean_project.sh`)  
✅ **CI/CD Templates** — Reusable GitHub Actions workflow for PR testing & release packaging (`templates/unity-ci.yml`)  
✅ **Helper Scripts** — Pre-configured bash/python scripts in `scripts/` for quick execution  

## Quick Start

### 1. Using Helper Scripts
```bash
# Bootstrap new URP project
./unity6/scripts/bootstrap_project.sh MyGame ~/Projects 6000.7.0a3 com.unity.template.urp-blank

# Run EditMode unit tests
./unity6/scripts/run_tests.sh ~/Projects/MyGame EditMode TestResults/results.xml

# Run Profiling Session & Analyze Performance
./unity6/scripts/run_profiling_session.sh ~/Projects/MyGame TestResults/profiler.log Mobile

# Build Standalone macOS binary
./unity6/scripts/build_project.sh ~/Projects/MyGame StandaloneOSX Builds/OSX/MyGame.app

# Parse Editor Log for compilation errors
python3 ./unity6/scripts/parse_editor_log.py ~/Projects/MyGame/Logs/Editor.log --json
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, build targets, test filtering, profiling budgets, log diagnostics, and CI/CD best practices.

## Helper Scripts & Templates

- `unity6/scripts/bootstrap_project.sh` — Project initialization & verification
- `unity6/scripts/build_project.sh` — Headless build execution runner
- `unity6/scripts/run_tests.sh` — EditMode & PlayMode test execution runner
- `unity6/scripts/profile_performance.py` — Profiling data analyzer & platform budget checker
- `unity6/scripts/run_profiling_session.sh` — Automated profiling session runner
- `unity6/scripts/parse_editor_log.py` — Diagnostic log parsing tool
- `unity6/scripts/clean_project.sh` — Cache & lockfile cleanup utility
- `unity6/scripts/build_addressables.sh` — Addressables asset bundle builder
- `unity6/scripts/configure_settings.py` — Project settings configurator
- `unity6/templates/unity-ci.yml` — GitHub Actions CI/CD template

## Quality & Security

- **Automated Validation** — GitHub Actions validates SKILL.md structure and JSON evals on every commit
- **CodeQL Security** — Static analysis across supported languages
- **Security Policy** — See [SECURITY.md](SECURITY.md) for details

## Support

- **GitHub:** [TheLazyIndianTechie/unity6](https://github.com/TheLazyIndianTechie/unity6)
- **skills.sh:** [View on skills.sh](https://skills.sh/TheLazyIndianTechie/unity6)

## License

MIT — See [LICENSE](LICENSE) for details

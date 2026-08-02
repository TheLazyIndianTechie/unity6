# Unity6 Skill

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup, package management, test runner execution, and build automation workflows using the modern `unity` CLI. This skill enables agents to initialize projects, run EditMode/PlayMode tests, build standalone binaries, and manage editor processes end-to-end.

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
✅ **Helper Scripts** — Pre-configured bash scripts in `scripts/` for quick execution  
✅ **Verification & Process Control** — Monitor editor PIDs, pipeline status, and lockfile cleanup  
✅ **CI/CD Ready** — Non-interactive flags, JSON output, robust error handling  

## Requirements

- `unity` CLI v1.0.0-beta.3 or later
- 10–30 GB disk space (if installing new editor)
- Modern `unity` CLI only (no legacy Hub CLI support)

## Quick Start

### 1. Using Helper Scripts
```bash
# Bootstrap new URP project
./unity6/scripts/bootstrap_project.sh MyGame ~/Projects 6000.7.0a3 com.unity.template.urp-blank

# Run EditMode unit tests
./unity6/scripts/run_tests.sh ~/Projects/MyGame EditMode TestResults/results.xml

# Build Standalone macOS binary
./unity6/scripts/build_project.sh ~/Projects/MyGame StandaloneOSX Builds/OSX/MyGame.app
```

### 2. Direct CLI Commands
```bash
# Detect installed editors
unity editors --installed --json

# Create project with URP template
unity projects new MyGame \
  --editor-version 6000.7.0a3 \
  --template com.unity.template.urp-blank \
  --path ~/Projects \
  --non-interactive

# Install Pipeline package
unity pipeline install --project-path ~/Projects/MyGame --non-interactive

# Execute EditMode tests
unity test --project-path ~/Projects/MyGame --test-platform EditMode --test-results TestResults/results.xml --non-interactive

# Perform headless build
unity build --project-path ~/Projects/MyGame --build-target StandaloneOSX --output-path Builds/OSX/MyGame.app --non-interactive
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, build targets, test filtering, error handling, and CI/CD best practices.

## Helper Scripts

- `unity6/scripts/bootstrap_project.sh` — Project initialization & verification
- `unity6/scripts/build_project.sh` — Headless build execution runner
- `unity6/scripts/run_tests.sh` — EditMode & PlayMode test execution runner

## Evaluations

Test cases and assertions in `unity6/evals/evals.json` cover:
- Editor detection & version parsing
- Project creation & template configuration
- Pipeline package installation & manifest check
- EditMode & PlayMode test execution
- Standalone game builds
- Package dependency management

## Quality & Security

- **Automated Validation** — GitHub Actions validates SKILL.md structure and JSON evals on every commit
- **CodeQL Security** — Weekly static analysis across supported languages
- **Dependabot** — Automated dependency updates for GitHub Actions
- **Security Policy** — See [SECURITY.md](SECURITY.md) for vulnerability reporting

## Support

- **GitHub:** [TheLazyIndianTechie/unity6](https://github.com/TheLazyIndianTechie/unity6)
- **skills.sh:** [View on skills.sh](https://skills.sh/TheLazyIndianTechie/unity6)
- **Issues:** [Report bugs or request features](https://github.com/TheLazyIndianTechie/unity6/issues)

## License

MIT — See [LICENSE](LICENSE) for details

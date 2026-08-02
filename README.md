# Unity6 Skill

[![skills.sh](https://skills.sh/b/TheLazyIndianTechie/unity6)](https://skills.sh/TheLazyIndianTechie/unity6)
[![Validation Workflow](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/validate.yml)
[![CodeQL Analysis](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml/badge.svg)](https://github.com/TheLazyIndianTechie/unity6/actions/workflows/codeql.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Automate Unity 6 project setup workflows using the modern `unity` CLI. This skill enables agents to initialize new Unity projects end-to-end: check available editors, create projects from templates, install the Pipeline package, and verify the build environment.

## Quick Install

```bash
npx skills add TheLazyIndianTechie/unity6
```

## Features

✅ **Editor Management** — List and detect installed Unity 6 editors  
✅ **Project Creation** — Create projects with template selection (URP, 2D, etc.)  
✅ **Pipeline Setup** — Install and verify the Unity Pipeline package  
✅ **Verification** — Multi-stage verification (manifest check → editor launch → pipeline status)  
✅ **CI/CD Ready** — Non-interactive flags, JSON output, robust error handling  

## Requirements

- `unity` CLI v1.0.0-beta.3 or later
- 10–30 GB disk space (if installing new editor)
- Modern `unity` CLI only (no legacy Hub CLI support)

## Quick Start

```bash
# 1. Check installed editors
unity editors --installed --json

# 2. Create a project with URP template
unity projects new MyGame \
  --editor-version 6000.7.0a3 \
  --template com.unity.template.urp-blank \
  --path ~/Projects \
  --non-interactive

# 3. Install Pipeline package
unity pipeline install --project-path ~/Projects/MyGame --non-interactive

# 4. Verify setup
unity pipeline list
```

## Documentation

See [SKILL.md](unity6/SKILL.md) for detailed instructions, error handling, and CI/CD best practices.

## Evaluations

Test cases and assertions in `unity6/evals/` — run manually with `unity` CLI or integrate into your agent workflows.

## Known Limitations

- **No graceful editor close** — No CLI command to quit running editors (use system process management or `--timeout`)
- **No async-wait utilities** — Must poll status commands manually
- **Beta API** — Output formats may change as `unity` CLI stabilizes

## Future Extensions

- Build automation (`unity build` command)
- Test automation (`unity test` command)
- Advanced editor commands (asset/scene manipulation)
- Project lifecycle management (close/quit editors)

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

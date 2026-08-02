# Contributing to unity6 Skill

Thanks for your interest in improving the unity6 skill! This document provides guidelines and instructions for contributing.

## How to Contribute

### Reporting Issues

Found a bug or have a feature request? Please open a GitHub issue with:
- **Clear title** — summarize the problem or request
- **Description** — explain what's happening and why it's a problem
- **Steps to reproduce** — for bugs, provide reproduction steps
- **Expected vs actual behavior** — what should happen vs what actually happens
- **Unity CLI version** — output of `unity --version`
- **Environment** — macOS/Windows/Linux, architecture (arm64/x86_64)

### Proposing Changes

1. **Fork the repository** — create your own copy
2. **Create a feature branch** — `git checkout -b feature/your-feature-name`
3. **Make your changes**:
   - Follow the existing structure and tone
   - Update relevant documentation
   - Test your changes with the workflow
4. **Commit with clear messages** — explain the *why*, not just the *what*
5. **Push and open a Pull Request** with:
   - Clear title and description
   - Reference to related issues
   - Explanation of changes and testing performed

### Improving Documentation

- Fix typos or unclear wording
- Add examples or clarifications
- Improve error message guidance
- Update workflow for new `unity` CLI versions

### Testing Changes

Before submitting:
1. Test all 4 workflow steps manually
2. Verify error scenarios are handled correctly
3. Check that commands work on your platform (macOS/Windows/Linux)
4. Ensure JSON output parsing works as expected

## Skill Development Guidelines

### SKILL.md Structure

- Keep instructions clear and agent-actionable
- Include platform-specific variants (macOS/Windows/Linux)
- Document error scenarios and recovery steps
- Use real examples and verified command formats
- Note any beta/unstable features

### Testing & Validation

- Add test cases to `evals/` for new workflows
- Document expected outputs
- Include assertions that are objectively verifiable
- Test on supported platforms before merging

### Versioning

We follow semantic versioning. Include version bumps in PRs:
- **Major (1.0.0 → 2.0.0)** — Breaking changes to workflow or command format
- **Minor (1.0.0 → 1.1.0)** — New features, new error handling, new platforms
- **Patch (1.0.0 → 1.0.1)** — Bug fixes, documentation updates

## Code of Conduct

Be respectful and constructive. We're building a helpful resource for game developers and AI agents.

## Questions?

Open a discussion or issue if you have questions about contributing. We're here to help!

---

**Thanks for contributing to making Unity automation better!** 🎮

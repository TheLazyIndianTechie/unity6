# Git Workflow & Tool Discovery Rules

1. **Always Use Feature Branches**:
   - Create a dedicated feature branch (`feature/<feature-name>` or `fix/<fix-name>`) before making code modifications or commits.
   - Never push commits directly to `master` or `main`.

2. **Automated Pull Request Creation (`gh pr`)**:
   - After pushing a feature branch, automatically create the Pull Request using `gh pr create` with a descriptive title and summary body.
   - Provide the generated GitHub Pull Request URL to the user.

3. **Inspect Local Tools via `--help`**:
   - Before assuming command flags, subcommands, or capabilities of local CLI tools (e.g. `unity`, `gh`), always execute `<tool> --help` and `<tool> <subcommand> --help` to verify installed version capabilities.
   - Use direct binary inspection to discover native flags, MCP integrations, and environment configurations before writing custom scripts or documentation.

4. **Prefer Native `unity command eval` over External Scripts**:
   - When modifying Unity `PlayerSettings`, graphics APIs, build targets, or profiling settings, use native `unity command eval "<C# Expression>"` expressions directly via the `com.unity.pipeline` connection.
   - Avoid creating external Python or shell wrapper scripts when native CLI commands or `unity command eval` expressions can achieve the same result natively inside Unity.

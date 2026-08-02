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

4. **RESTRICT External Scripts (100% Native Unity CLI Architecture)**:
   - **Never use external shell or Python scripts** for Unity project automation, as they are fragile and slow due to domain reloads.
   - **For Simple Logic & Queries (1-2 lines)**: Use `unity command eval "<C# Expression>"` (e.g., `PlayerSettings.colorSpace = ColorSpace.Linear;`).
   - **For Complex Workflows**: Create a native C# `.cs` file, place it in an `Editor` folder inside the user's project, and use the `[CliCommand]` and `[CliArg]` attributes. Execute it via `unity command <name>`.

# Git Workflow Rules

1. **Always Use Feature Branches**:
   - Create a dedicated feature branch (`feature/<feature-name>` or `fix/<fix-name>`) before making code modifications or commits.
   - Never push commits directly to `master` or `main`.

2. **Automated Pull Request Creation (`gh pr`)**:
   - After pushing a feature branch, automatically create the Pull Request using `gh pr create` with a descriptive title and summary body.
   - Provide the generated GitHub Pull Request URL to the user.

# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in the unity6 skill, **please do not open a public issue**. Instead, please report it responsibly:

1. **Email security concerns** to: security@example.com
2. **Include details**:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if you have one)

3. **What to expect**:
   - Acknowledgment within 48 hours
   - Investigation and remediation timeline
   - Credit in the fix (if you wish)
   - Public disclosure once patched

## Security Considerations

### Command Execution
This skill executes Unity CLI commands. Users should:
- Only use trusted versions of the `unity` CLI
- Keep their `unity` CLI updated
- Review generated commands before execution in critical environments

### Project Access
The skill reads and modifies project files. Users should:
- Run on trusted machines
- Use version control (git) to track changes
- Backup projects before running on critical work

### Data Handling
The skill does not:
- Collect or transmit project data
- Store sensitive information
- Make external network requests (beyond `unity` CLI's own operations)

### Known Limitations
- The skill relies on the `unity` CLI's security implementation
- No validation of `unity` CLI binary integrity
- Assumes user has legitimate access to their Unity projects

## Updating Dependencies

The skill depends on:
- **`unity` CLI** — Keep updated via `unity upgrade`
- **Platform CLI tools** — Ensure bash/PowerShell are up to date

Monitor [Unity's security advisories](https://security.unity.com/) for any relevant issues.

## Code Review

This skill is open source. Security comes from community review. If you spot a potential issue:
- Open an issue (for non-critical findings)
- Follow the responsible disclosure process above (for critical vulnerabilities)

---

**Thanks for helping keep this skill secure!** 🔒

# Set up your Git learning environment

Run commands in your own Bash-compatible terminal: macOS/Linux or Git Bash (Windows). Run browser PR/MR and hosted settings steps in the authorised practice repository's web interface. Python 3 is needed only for the optional static checks.

Check Git:

```bash
# Print the installed Git version.
git --version
```

Install it if needed: macOS uses `xcode-select --install` or `brew install git`; Ubuntu/Debian uses `sudo apt update && sudo apt install -y git`; Fedora uses `sudo dnf install -y git`. On Windows use Git for Windows and Git Bash.

Configure commit identity with your own values, then inspect. These `--global` commands affect your user-level Git settings across repositories. If you already have an organisation's identity configuration, inspect it first and use repository-local settings inside your disposable project instead (`git config user.name` and `git config user.email` without `--global`). The email appears in commit metadata; use a verified or provider-provided privacy address as appropriate.

```bash
# Set your user-level commit name (replace the placeholder).
git config --global user.name "YOUR NAME"
# Set your user-level commit email (replace the example).
git config --global user.email "you@example.com"
# Set the user-level default initial branch name.
git config --global init.defaultBranch main
# Read the configured user-level identity value.
git config --global user.name
# Read the configured user-level identity value.
git config --global user.email
```

Git uses the identity configured for a commit; this is separate from hosted authentication. A configured name/email does not sign you in to GitHub or GitLab.

Keep practice repositories **outside** this repository, unless you deliberately use `scripts/new-practice-repo.sh`, which puts independent projects under its ignored `practice/` directory. A clone of this repository is a source of examples, not the destination for exercise commits.

For hosted examples you need a GitHub/GitLab account, a separate practice remote you own or may use, and HTTPS credential-manager or approved SSH authentication. Verify `git remote -v` before any push. Do not paste passwords or tokens into tracked files.

# 01 — First repository

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Create a clean local Git repository, understand tracked, ignored and staged files, and commit the initial project.

**Success criteria:** One commit on `main`; only `README.md` and `.gitignore` are tracked, `example.log` is ignored and the worktree is clean.

**Where to run:** Your local Bash-compatible terminal; start in your home directory, then use `~/git-practice`. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** Git installed, commit identity set, no existing `~/git-practice` directory. Run outside the cloned examples repository. Inspect any existing path before proceeding.

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir git-practice
# Change working directory to git-practice.
cd git-practice
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Create the initial files

Confirm that the path is the newly created practice directory and that `git status` says there are no commits yet. If the directory already exists, stop and preserve it. The following `>` redirections create or replace files, so do not use them over existing work. The here-document runs up to the line containing only `EOF`; copy that entire block together.

```bash
# Write the specified practice content to the named file (overwrites existing content).
echo "# Git Practice" > README.md
# Append the specified practice text to the named file.
echo "This repository is for learning Git workflows." >> README.md
# Write the complete here-document to the new practice file.
cat > .gitignore <<'EOF'
.env
*.pem
*.key
.aws/
*.tfstate*
*.log
dist/
build/
node_modules/
.vscode/
.idea/
EOF
# Create an empty example log to verify ignore rules.
touch example.log
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Explain which ignore rule matches the sample log.
git check-ignore -v example.log
```

## Stage and commit only the intended files

Before committing, inspect the staged diff. `git diff --cached --check` is silent on success; it checks whitespace, not correctness of content. A successful commit requires a configured name and email.

```bash
# Stage the named file(s) or their changes for the next commit.
git add README.md .gitignore
# Check the staged diff for whitespace errors before committing.
git diff --cached --check
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Initial project setup"
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# List the files tracked in the Git index.
git ls-files
# Display recent commit history for the specified reference.
git log --oneline
```

**Expected:** `main` has one commit, only `.gitignore` and `README.md` are tracked, `example.log` is ignored, and the worktree is clean. Keep the directory for exercise 02.


## Finish and retain the right state

Retain `~/git-practice` and its initial commit for Chapter 2. Do not delete the ignored log if you want to inspect it later. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 2](../chapter-02-branches-and-history/README.md) · [Validation guide](../../docs/VALIDATION.md)

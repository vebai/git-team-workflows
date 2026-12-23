# 02 — Branches and history

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Create a focused feature branch, inspect its two commits and compare its contents with main without integrating it.

**Success criteria:** Two commits ahead of `main` on `feature/add-team-notes`; its file is absent on main and present on the feature branch.

**Where to run:** Your local terminal in the existing `~/git-practice` repository. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** Continue the clean `~/git-practice` repository from exercise 01. If your practice directory has a different name, substitute its real path.

```bash
# Change working directory to ~/git-practice.
cd ~/git-practice
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Switch the current worktree to main after verifying it is safe.
git switch main
# Display recent commit history for the specified reference.
git log --oneline -3
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/add-team-notes
# Write the specified practice content to the named file (overwrites existing content).
printf 'Team workflow notes\n' > team-notes.md
# Stage the named file(s) or their changes for the next commit.
git add team-notes.md
# Create a commit from the staged changes with the stated message.
git commit -m "Add team notes file"
# Append the specified practice text to the named file.
printf 'Use branches for separate work.\n' >> team-notes.md
# Stage the named file(s) or their changes for the next commit.
git add team-notes.md
# Create a commit from the staged changes with the stated message.
git commit -m "Add branch workflow note"
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Show commits on the feature branch that are not reachable from main.
git log --oneline main..feature/add-team-notes
# Compare the branch's changes from its merge base with main.
git diff main...feature/add-team-notes
```

## Verify separation

Check that the file is absent from `main`. If it unexpectedly exists, stop and inspect branch history; do not delete the file to make this check pass:

```bash
# Switch the current worktree to main after verifying it is safe.
git switch main
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Check whether the feature-only file is unexpectedly present on main.
if [ -e team-notes.md ]; then
  # Print the observed outcome.
  echo "UNEXPECTED: team-notes.md exists on main"
else
  # Print the observed outcome.
  echo "EXPECTED: team-notes.md is absent on main"
fi
```

Return to your feature branch:

```bash
# Switch the current worktree to feature/add-team-notes after verifying it is safe.
git switch feature/add-team-notes
# Read the specified file to verify its contents.
cat team-notes.md
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

**Expected:** two feature commits, `main` unchanged, and both notes visible only on the feature branch. Do not push these exercise branches to the examples repository.


## Finish and retain the right state

Retain the feature branch and `~/git-practice` for history review. Chapter 3 uses a different directory and remote. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 3](../chapter-03-remotes/README.md) · [Validation guide](../../docs/VALIDATION.md)

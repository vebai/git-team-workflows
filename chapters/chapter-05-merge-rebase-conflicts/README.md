# 05 — Merge, rebase and conflict resolution

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Compare merge with rebase in independent local history and resolve a deliberately introduced text conflict.

**Success criteria:** Merge retains both histories; rebase changes the replayed commit ID; resolved conflict produces a clean two-parent merge commit.

**Where to run:** Your local terminal; create the new `~/merge-rebase-lab` and `~/conflict-lab` directories separately. No remote is needed. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


Use **two new local disposable directories**. Do not run these exercises in a project with shared history. Inspect existing paths before creating them.

## A. Compare merge and rebase

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir merge-rebase-lab
# Change working directory to merge-rebase-lab.
cd merge-rebase-lab
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Write the specified practice content to the named file (overwrites existing content).
echo "Base line" > notes.txt
# Stage the named file(s) or their changes for the next commit.
git add notes.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Initial commit"
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/merge-test
# Append the specified practice text to the named file.
echo "Feature line" >> notes.txt
# Stage the named file(s) or their changes for the next commit.
git add notes.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Add feature line"
# Switch the current worktree to main after verifying it is safe.
git switch main
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/rebase-test
# Write the specified practice content to the named file (overwrites existing content).
echo "Feature line" > rebase-note.txt
# Stage the named file(s) or their changes for the next commit.
git add rebase-note.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Add rebase feature line"
# Switch the current worktree to main after verifying it is safe.
git switch main
# Write the specified practice content to the named file (overwrites existing content).
echo "Main branch update" > main.txt
# Stage the named file(s) or their changes for the next commit.
git add main.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Add main branch update"
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
```

Compare histories before and after integration:

```bash
# Switch the current worktree to feature/merge-test after verifying it is safe.
git switch feature/merge-test
# Merge main into the current feature branch, retaining its commit history.
git merge --no-edit main
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Switch the current worktree to feature/rebase-test after verifying it is safe.
git switch feature/rebase-test
# Print the full SHA and subject of the selected latest commit.
git log -1 --format='%H %s'
# Replay the private feature branch's commits on top of main.
git rebase main
# Print the full SHA and subject of the selected latest commit.
git log -1 --format='%H %s'
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

**Expected:** merge retains the original feature commit; rebase creates a new commit ID for the replayed feature change.

## B. Create and repair a conflict

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir conflict-lab
# Change working directory to conflict-lab.
cd conflict-lab
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Write the specified practice content to the named file (overwrites existing content).
echo "Initial content" > file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Initial commit"
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/conflict
# Write the specified practice content to the named file (overwrites existing content).
echo "Feature branch content" > file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Feature branch change"
# Switch the current worktree to main after verifying it is safe.
git switch main
# Write the specified practice content to the named file (overwrites existing content).
echo "Main branch content" > file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Main branch change"
```

The next command is **expected to stop with a conflict**. If Git unexpectedly succeeds, stop and inspect the history instead of proceeding with the resolution. It is not a successful merge:

```bash
# Attempt the deliberately conflicting merge; inspect status to confirm the expected conflict.
git merge feature/conflict || echo "Expected merge conflict"
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Read the specified file to verify its contents.
cat file.txt
```

The file should contain conflict markers such as `<<<<<<<`, `=======` and `>>>>>>>`; `git status` will report unmerged paths. Repair the conflict in this disposable repository and verify:

```bash
# Write the specified practice content to the named file (overwrites existing content).
printf 'Main branch content\nFeature branch content\n' > file.txt
# Read the specified file to verify its contents.
cat file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Check the staged diff for whitespace errors before committing.
git diff --cached --check
# Create a commit from the staged changes with the stated message.
git commit -m "Resolve merge conflict"
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Print the parents of the current commit; a merge commit should have two.
git show --format='%P' --no-patch HEAD
```

**Expected:** `file.txt` has exactly the two lines shown, a clean worktree and a two-parent merge commit. Do not use `git reset --hard` as a blanket conflict fix. If you intend to abandon the in-progress merge instead of completing it, run `git merge --abort` in this disposable repository, inspect status and retry only when ready. If a rebase fails in Part A, inspect `git status`, resolve the selected files, stage them and use `git rebase --continue`; use `git rebase --abort` only to abandon the operation. Do not rebase published shared commits without agreement.


## Finish and retain the right state

Keep both repositories for history comparison or discard their directories only after inspecting them. Neither is needed for Chapter 6. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 6](../chapter-06-recovery/README.md) · [Validation guide](../../docs/VALIDATION.md)

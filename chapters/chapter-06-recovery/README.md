# 06 — Recovery drills

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Practise restore, unstage, amend, reset, reflog recovery, revert and scoped clean without risking real work.

**Success criteria:** Recover the saved commit as `recovered-work`; revert retains the original commit in history, and the worktree is clean after scoped cleanup.

**Where to run:** Your local terminal, only inside a new `~/recovery-lab` repository. No remote is needed. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Safety:** use a **new disposable** `~/recovery-lab` directory; the commands deliberately amend, reset and clean practice files. Check for an existing directory and never overwrite work.

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir recovery-lab
# Change working directory to recovery-lab.
cd recovery-lab
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Write the specified practice content to the named file (overwrites existing content).
echo "Line 1" > file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Initial commit"
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Inspect and discard one unstaged edit

`git restore file.txt` discards unstaged changes to that tracked file. This is intentional here; never use it on work you want to keep.

```bash
# Append the specified practice text to the named file.
echo "Temporary change" >> file.txt
# Inspect unstaged tracked-file changes.
git diff
# Discard the intentional unstaged changes to the named tracked file.
git restore file.txt
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Unstage without discarding content

```bash
# Append the specified practice text to the named file.
echo "Another change" >> file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Inspect the staged content that will enter the next commit.
git diff --cached
# Remove the changes from the index without discarding the worktree edit.
git restore --staged file.txt
# Inspect unstaged tracked-file changes.
git diff
# Discard the intentional unstaged changes to the named tracked file.
git restore file.txt
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Amend a local unshared commit

Amending replaces the commit and gives it a new SHA. Do this only before sharing it.

```bash
# Append the specified practice text to the named file.
echo "Amend practice" >> file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Wrong message"
# Display recent commit history for the specified reference.
git log -1 --oneline
# Replace the latest unshared commit with the corrected message; its SHA changes.
git commit --amend -m "Add amend practice"
# Display recent commit history for the specified reference.
git log -1 --oneline
```

## Soft reset and scoped cleanup

```bash
# Append the specified practice text to the named file.
echo "This will be undone" >> file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Bad commit"
# Move the branch back one commit while retaining the staged changes.
git reset --soft HEAD~1
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect the staged content that will enter the next commit.
git diff --cached
```

Only after confirming you are still in the disposable `recovery-lab` and all pending content is disposable. `git reset --hard` discards tracked changes from both the index and worktree. Check your repository and pending changes first:

```bash
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect the staged content that will enter the next commit.
git diff --cached
```

Proceed only if those observations identify precisely the lab changes you intend to discard:

```bash
# Discard the pending tracked edits and reset index/worktree to HEAD (disposable lab only).
git reset --hard HEAD
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Recover a lost commit

The hard reset below intentionally moves main backwards. Keep the saved SHA in the same terminal session. If using another terminal, recover the exact SHA from `git reflog` rather than copying an unrelated example ID.

```bash
# Append the specified practice text to the named file.
echo "This commit will be lost" >> file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Commit to recover"
# Save the exact current commit SHA before moving the branch.
LOST_COMMIT=$(git rev-parse HEAD)
# Deliberately move main back one commit and discard tracked changes (disposable lab only).
git reset --hard HEAD~1
# Inspect local reference movements to locate a prior commit.
git reflog
# Create a named branch pointing to the exact saved lost commit.
git branch recovered-work "$LOST_COMMIT"
# Verify the recovery branch points to the rescued commit.
git log -1 --oneline recovered-work
# Read the recovered file from the recovery branch without switching.
git show recovered-work:file.txt
```

Verify `recovered-work` contains the lost line even though main no longer contains that commit. Reflog entries are local and can expire, so a named recovery branch is the durable reference.

## Revert a change while retaining history

```bash
# Append the specified practice text to the named file.
echo "Revert this test edit" >> file.txt
# Stage the named file(s) or their changes for the next commit.
git add file.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Add edit to revert"
# Create a new commit that reverses the selected change without rewriting history.
git revert --no-edit HEAD
# Display recent commit history for the specified reference.
git log --oneline -4
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Preview removal of an untracked practice file

```bash
# Write the specified practice content to the named file (overwrites existing content).
echo "temporary" > scratch.tmp
# Preview untracked files and directories that clean would remove; do not delete yet.
git clean -nd
# Show concise tracked and untracked file status.
git status --short
```

Only if the preview shows this known disposable file. The restricted pathspec below prevents cleaning unrelated untracked files. `git clean` removes untracked files permanently:

```bash
# Permanently remove only the inspected untracked scratch.tmp file.
git clean -fd -- scratch.tmp
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

**Expected:** recovered-work names the rescued commit, revert preserved history, and the worktree is clean after inspected cleanup. Never use these history-changing steps in this examples repository.


## Finish and retain the right state

Retain `recovered-work` until you have inspected the recovered file. Do not apply any reset or cleanup commands to your real repository. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 7](../chapter-07-tags-and-releases/README.md) · [Validation guide](../../docs/VALIDATION.md)

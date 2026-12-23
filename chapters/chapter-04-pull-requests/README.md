# 04 — Review and merge a pull request

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Review a real pull/merge request, update the same branch in response to feedback and verify the merged main locally.

**Success criteria:** The PR/MR shows both changes before integration; local main contains the merged content and is clean.

**Where to run:** Your local terminal in `~/remote-practice` and the browser interface of that same practice remote. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** continue the same `remote-practice` project and pushed `feature/add-note` branch from exercise 03. Do not start another repository for this exercise.

```bash
# Change working directory to ~/remote-practice.
cd ~/remote-practice
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# List local and remote-tracking branches with commit/upstream details.
git branch -avv
```

## Open the PR/MR in your browser

**Hosted step:** In GitHub, open Pull requests → New pull request; in GitLab, open Merge requests → New merge request. Open a PR/MR on **your practice remote** with source `feature/add-note` and target `main`. Title: `Update README with remote connection note`. Inspect the diff, commits, checks and permitted merge method.

Add a clarification to the existing branch and push it:

```bash
# Switch the current worktree to feature/add-note after verifying it is safe.
git switch feature/add-note
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Append the specified practice text to the named file.
echo "Changes are reviewed before merging into main." >> README.md
# Inspect unstaged tracked-file changes.
git diff
# Stage the named file(s) or their changes for the next commit.
git add README.md
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Clarify remote connection note"
# Push the current branch's commits to its configured upstream after verifying the remote.
git push
```

## Inspect and integrate in the browser

**Hosted step:** Reopen the same PR/MR. Confirm the new commit appears. Review any rules or required checks. Merge only when permitted. A self-created change is not an independent approval.

## Synchronise your local main

Once the hosting interface confirms the PR/MR is merged:

```bash
# Switch the current worktree to main after verifying it is safe.
git switch main
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Move local main forward to the fetched remote commit only if no merge commit is needed.
git merge --ff-only origin/main
# Read the specified file to verify its contents.
cat README.md
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect local branches and their configured upstreams.
git branch -vv
```

**Expected:** both documentation lines are present on `main`, and your worktree is clean. If `git merge --ff-only` fails, inspect divergent history and do not reset to make it pass.


## Finish and retain the right state

Keep the remote and merged main for optional later review. Delete a feature branch only after confirming integration and ownership. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 5](../chapter-05-merge-rebase-conflicts/README.md) · [Validation guide](../../docs/VALIDATION.md)

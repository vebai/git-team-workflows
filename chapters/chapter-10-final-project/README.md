# 10 — Complete team workflow

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Complete a team-style workflow: create a branch, review and update a PR, integrate it and publish an annotated practice release tag.

**Success criteria:** The merged main contains both contribution sections and the remote annotated `v1.0.0` points at the chosen integrated commit.

**Where to run:** Your local terminal; start at home, clone your approved disposable hosted repository into `~/git-team-final`, then use its browser PR/MR interface. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** a **separate, disposable hosted** repository you control, initialised with README.md and main. Create a local directory named `git-team-final` only if that path is available. Replace `YOUR_PRACTICE_REMOTE_URL` with its actual URL.

## Prepare and branch

```bash
# Change working directory to ~.
cd ~
# Clone your verified, separate hosted practice repository into git-team-final (replace the URL).
git clone YOUR_PRACTICE_REMOTE_URL git-team-final
# Change working directory to git-team-final.
cd git-team-final
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Switch the current worktree to main after verifying it is safe.
git switch main
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Move local main forward to the fetched remote commit only if no merge commit is needed.
git merge --ff-only origin/main
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/add-contributing-guide
```

## Create, inspect and publish the change

Before writing, verify that `CONTRIBUTING.md` is not already present in the chosen practice repository. The following here-document creates or overwrites it. If it exists, preserve it and use another new disposable project rather than replacing existing guidance.

```bash
# Write the complete here-document to the new practice file.
cat > CONTRIBUTING.md <<'EOF'
# Contributing to This Project

Thank you for considering contributing to this project.

## How to Contribute
1. Create a feature branch.
2. Make your changes.
3. Inspect and commit the intended changes.
4. Push the feature branch.
5. Open a pull request or merge request.
6. Respond to review feedback.
7. Integrate when requirements are met.
EOF
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Stage the named file(s) or their changes for the next commit.
git add CONTRIBUTING.md
# Check the staged diff for whitespace errors before committing.
git diff --cached --check
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Add contribution guidelines"
# Compare the branch's changes from its merge base with main.
git diff main...HEAD
# Publish the named practice branch and configure its upstream.
git push -u origin feature/add-contributing-guide
```

**Hosted step:** Open a PR/MR from `feature/add-contributing-guide` into `main`, inspect the diff and check state, and ask for review where required.

## Respond to feedback on the same branch

```bash
# Append the complete here-document to the practice file.
cat >> CONTRIBUTING.md <<'EOF'

## Reporting Issues
If you find a bug, include:
- a clear description of the problem;
- steps to reproduce the issue; and
- the expected and actual behaviour.
EOF
# Inspect unstaged tracked-file changes.
git diff
# Stage the named file(s) or their changes for the next commit.
git add CONTRIBUTING.md
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Add issue reporting guidance"
# Push the current branch's commits to its configured upstream after verifying the remote.
git push
```

**Hosted step:** Confirm that the original PR/MR now shows the added commit. Inspect all required checks and approvals; self-review is not independent approval. Merge when the hosting platform permits it.

## Verify integration and publish a practice tag

Check that `v1.0.0` does not already exist locally or remotely before creating it. Stop if it exists; never move an existing release tag just to repeat the exercise. A tag push may trigger any workflow configured by the remote, so ensure this practice remote has no deployment automation.

Only after the PR/MR is reported **merged**:

```bash
# Switch the current worktree to main after verifying it is safe.
git switch main
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Move local main forward to the fetched remote commit only if no merge commit is needed.
git merge --ff-only origin/main
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Read the specified file to verify its contents.
cat CONTRIBUTING.md
# Display recent commit history for the specified reference.
git log -1 --oneline
# Create a new annotated tag pointing to the current commit with a release message.
git tag -a v1.0.0 -m "Release version 1.0.0"
# Inspect the annotated tag metadata and the commit it references.
git show v1.0.0
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Publish only the selected annotated release tag to the verified practice remote.
git push origin v1.0.0
# List remote tag references and peeled annotated tag commit references.
git ls-remote --tags origin v1.0.0
```

Compare the peeled annotated tag commit (`v1.0.0^{}`) from the remote with the local release commit. A tag-object SHA differs from its target commit SHA. **Expected:** main contains both sections and the remote tag identifies the selected merged commit. Publishing a tag is not a deployment.

## Optional cleanup

```bash
# Print the active branch name.
git branch --show-current
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# List local branches whose history is reachable from main.
git branch --merged main
# Delete the named integrated local branch only if Git's safety check permits it.
git branch -d feature/add-contributing-guide
```

If the host used squash merge, Git may not regard the local branch as merged; inspect carefully before any further deletion. Do not force-delete work merely to finish the exercise.


## Finish and retain the right state

Keep the merged main and release tag for evidence, or clean up only the disposable clone and hosted practice repository after inspecting them. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter index](../../README.md#chapter-exercises) · [Validation guide](../../docs/VALIDATION.md)

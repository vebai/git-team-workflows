# 03 — Hosted remotes, fetch, pull and push

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Connect a local repository to an authorised empty hosted remote, distinguish fetch from pull and publish a feature branch.

**Success criteria:** `origin/main` and `origin/feature/add-note` exist; fetch leaves the local file unchanged, while fast-forward pull incorporates the web edit.

**Where to run:** Your local terminal in a new `~/remote-practice` directory, plus the GitHub/GitLab browser interface for creating the empty remote and editing its README. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** an **empty, separate** GitHub or GitLab repository named `remote-practice` under an account you control. Create it in the hosting interface **without** README, licence or ignore file. Check that `~/remote-practice` does not already contain work.

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir remote-practice
# Change working directory to remote-practice.
cd remote-practice
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Write the specified practice content to the named file (overwrites existing content).
echo "# Remote Practice" > README.md
# Stage the named file(s) or their changes for the next commit.
git add README.md
# Create a commit from the staged changes with the stated message.
git commit -m "Initial commit"
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

## Connect the local repository to your own remote

In GitHub choose **New repository**; in GitLab choose a blank project. Copy its HTTPS clone URL. Replace `YOUR-USERNAME` with the actual owner; for GitLab, substitute the entire URL with your group's/project's clone URL. Do not include a token or password in the URL. Verify the URL **before** pushing; a rejected push is not a reason to force-push:

```bash
# Configure origin with your verified empty hosted practice repository URL.
git remote add origin https://github.com/YOUR-USERNAME/remote-practice.git
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Publish the named practice branch and configure its upstream.
git push -u origin main
```

## Hosted edit — browser, not terminal

**Hosted step:** Open that practice repository in your browser. Edit `README.md` directly on remote `main`, append `Remote change for pull practice.` and commit through the web interface. The remote now has one commit that your local `main` does not.

```bash
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Read the specified file to verify its contents.
cat README.md
# Switch the current worktree to main after verifying it is safe.
git switch main
# Fetch and integrate origin/main only if local main can fast-forward.
git pull --ff-only origin main
# Read the specified file to verify its contents.
cat README.md
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

**Expected:** after `fetch`, the local README is unchanged; after `pull --ff-only`, it contains the remote-only line. Stop and inspect if fast-forward is refused.

## Publish the branch to be used in Chapter 4

Before continuing, confirm that `main` contains the remote edit and the worktree is clean:

```bash
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/add-note
# Append the specified practice text to the named file.
echo "This repository is connected to a remote." >> README.md
# Stage the named file(s) or their changes for the next commit.
git add README.md
# Create a commit from the staged changes with the stated message.
git commit -m "Update README"
# Publish the named practice branch and configure its upstream.
git push -u origin feature/add-note
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# List local remote-tracking branches.
git branch -r
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
```

**Expected:** both `origin/main` and `origin/feature/add-note` exist. Leave this remote and branch intact for exercise 04. HTTPS authentication or approved SSH access is needed for real hosted operations.


## Finish and retain the right state

Keep the remote and both pushed branches intact for Chapter 4. Do not delete or rename origin. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 4](../chapter-04-pull-requests/README.md) · [Validation guide](../../docs/VALIDATION.md)

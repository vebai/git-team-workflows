# Cleanup

Run in your own local terminal inside the intended disposable clone (not the companion repository). First confirm the intended repository and working state:

```bash
# Print the current directory before making changes.
pwd
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# List local and remote-tracking branches with commit/upstream details.
git branch -avv
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
```

To remove an **already-integrated local feature branch**:

```bash
# List local branches whose history is reachable from main.
git branch --merged main
# Delete the named integrated local branch only if Git's safety check permits it.
git branch -d FEATURE_BRANCH
```

Switch to main only after the worktree is clean; do not delete a currently checked-out branch. Inspect the output of `git branch --merged main` before executing deletion. Replace `FEATURE_BRANCH` with an actual branch name. If a squash merge means the branch isn't recognised as merged, inspect its commits before deciding what to do. Remote branch deletion and release-tag deletion are separate decisions; do not automate either.

To remove a disposable **local practice directory**, first leave it and inspect its path and contents. Remove it using your normal file manager only after confirming there is no work to preserve. Do not delete this repository as part of exercise cleanup.

Hosted practice repositories are separate from local folders. In the browser, confirm the exact account, owner and project name before deleting a disposable remote or changing a lab-specific ruleset. Removing a local clone does not remove its remote, and deleting a remote does not remove your local commits. A published tag may have triggered a release workflow; review its effects before deletion.

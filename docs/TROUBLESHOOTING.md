# Troubleshooting

Run in your local terminal inside the intended practice clone; hosted PR/MR, rule and CI errors must additionally be inspected in the provider interface. Inspect the evidence before applying a fix:

```bash
# Print the current directory before making changes.
pwd
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect local branches and their configured upstreams.
git branch -vv
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all -12
```

- **Not a Git repository:** inspect the path and `cd` to the correct practice directory.
- **Identity unknown:** set `user.name` and `user.email` with the intended identity.
- **Non-fast-forward push:** fetch and inspect divergent history. Do not force-push to clear the message.
- **Merge conflict:** inspect `git status`, open the conflicted file, resolve, stage and commit; use `git merge --abort` only when that is the intended rollback.
- **Permission denied on push:** verify the remote owner, URL and permitted authentication method. Do not paste credentials into a remote URL saved in an example.
- **Rejected by branch policy:** preserve your local commit on a feature branch, inspect the server's actual requirements and open a PR/MR.
- **Untracked files:** use `git status --short`, inspect each file and only then choose what to stage or remove.

### Diagnose a non-fast-forward rejection

Fetch only after checking ownership of origin, then inspect local-vs-remote history before deciding how to integrate it:

```bash
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all -12
# Compare commits unique to local main and origin/main after fetching.
git log --left-right --oneline main...origin/main
```

If the clone is behind and not diverged, a fast-forward update in the checked-out, clean main may be suitable. If diverged, preserve both histories and follow the team's merge/rebase rules. Do not force-push or reset as an automatic response.

Never use `git reset --hard`, `git clean -fd` or `git push --force` as a general-purpose repair command. Recovery drills belong in a disposable directory only.

# 08 — Branch protection

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Inspect and, where authorised, test server-side branch protection; preserve local work rather than bypassing rules.

**Success criteria:** Identify an actual enforced rule (or explicitly record that rule configuration was unavailable). Any rejected commit remains accessible locally or on a named feature branch.

**Where to run:** Your local terminal inside your approved disposable hosted practice clone and the GitHub/GitLab repository Settings/PR interface. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** a **disposable hosted** repository in an account where you may inspect or configure branch protection. Do not change rules on a shared production project.

## Inspect first

If you are reusing the authorised Chapter 3–4 repository, start in `~/remote-practice`; otherwise substitute the path to your disposable hosted clone. Check that the worktree is clean before switching.

```bash
# Change working directory to ~/remote-practice.
cd ~/remote-practice
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Switch the current worktree to main after verifying it is safe.
git switch main
# Download remote objects and update remote-tracking references without changing the worktree.
git fetch origin
# Move local main forward to the fetched remote commit only if no merge commit is needed.
git merge --ff-only origin/main
# Display recent commit history for the specified reference.
git log -1 --oneline
```

**Hosted step:** In your practice repository's Settings, inspect rulesets or branch protection for main. If supported, enable one appropriate requirement, such as a PR before merging or a required check. Observe what GitHub/GitLab actually enforces; simply running a check does not make it required.

## Test through a feature branch

```bash
# Create the named feature branch from the current commit and switch to it.
git switch -c feature/protection-test
# Write the specified practice content to the named file (overwrites existing content).
echo "Protection test" > protection-test.txt
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Stage the named file(s) or their changes for the next commit.
git add protection-test.txt
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Test protected branch workflow"
# Publish the named practice branch and configure its upstream.
git push -u origin feature/protection-test
```

**Hosted step:** Open a PR/MR targeting main. Inspect the mergeability message, unmet requirements, checks and approvals. If a rule blocks integration, satisfy it through the normal workflow rather than bypassing it.

## Preserve a commit after a rejected push

If a disposable practice remote rejects a commit you made locally on main, the commit remains in your clone. This is an optional recovery path, **not** a step to run from the feature branch above. Inspect `git branch --show-current` and `git log -1 --oneline` and confirm HEAD is the specific rejected commit on local main. From that commit, create a feature branch:

```bash
# Create a feature branch preserving the verified rejected commit.
git switch -c feature/protected-work
# Display recent commit history for the specified reference.
git log -1 --oneline
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Publish the named practice branch and configure its upstream.
git push -u origin feature/protected-work
```

Do this **only** in a disposable repository where that is the intended branch and you have permission to push it. Resetting main is a separate decision.

**Expected:** record which rule the server actually enforced and which observations were only simulations. If your account cannot configure protection, inspecting the available rules is sufficient; do not claim an absent rule was enforced.


## Finish and retain the right state

Keep the PR/MR and the rule observations. Review and revert only the lab-specific rule changes if you no longer need them. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 9](../chapter-09-cicd/README.md) · [Validation guide](../../docs/VALIDATION.md)

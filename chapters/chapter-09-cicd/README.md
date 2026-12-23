# 09 — CI/CD evidence

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Identify the exact source revision and actual CI checks; diagnose a deliberately failing check and verify recovery.

**Success criteria:** A run can be tied to its tested SHA and actual check results; if practising the optional fault, a missing required file fails the job and its restoration passes.

**Where to run:** Your local terminal inside the approved CI-enabled practice clone, plus the Actions/CI browser interface. The workflow steps run remotely on the CI runner. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


Use an existing CI-enabled practice project, or the [optional GitHub Actions example](../../examples/ci/git-checks.example.yml). The example checks whitespace and required files; it **does not deploy** anything.

## Inspect a Git revision

Enter your practice clone first (for example `~/remote-practice` from Chapter 4, if it is authorised for this CI exercise). Verify the remote and branch before editing anything.

```bash
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Print the active branch name.
git branch --show-current
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Print the full SHA and subject of the selected latest commit.
git log -1 --format='%H %s'
```

**Hosted step:** Open the repository's Actions / CI page. Record the triggering event, tested commit SHA, job, step commands, actual output and final conclusion. Also inspect branch settings to see whether the check was **required**, rather than merely run.

## Optional: run the example in your own practice remote

The example expects these files at the **root** of your disposable repository:

```text
README.md
config/app.yaml
.github/workflows/git-checks.yml
```

Use GitHub for this optional Actions example (GitLab uses a different CI configuration format). In your terminal, set `COMPANION_ROOT` to the actual absolute path of the downloaded companion, and switch to your own disposable hosted clone. The example below assumes both clones are in your home directory. If the companion clone is elsewhere, `COMPANION_ROOT` must point to that exact path. If an earlier run created the CI branch, choose a fresh disposable branch or inspect/resume it instead of overwriting work. Substitute actual paths if different.

```bash
# Set the absolute path of the reference clone; change it if yours is elsewhere.
COMPANION_ROOT="$HOME/git-team-workflows"
# Change working directory to ~/remote-practice.
cd ~/remote-practice
# Print the repository root; verify it is your disposable practice clone.
git rev-parse --show-toplevel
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
git switch -c feature/ci-checks
```

Only proceed if the branch and remote are correct and the worktree is clean. Inspect any existing `config/app.yaml` or `.github/workflows/git-checks.yml` first; do not overwrite unrelated configuration or workflows. Keep the existing README if present. If it is missing, copy the sample README from `examples/starter-project/README.md`.

```bash
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir -p config .github/workflows
# Copy the supplied example file into the verified practice clone.
cp "$COMPANION_ROOT/examples/starter-project/config/app.yaml" config/app.yaml
# Copy the supplied example file into the verified practice clone.
cp "$COMPANION_ROOT/examples/ci/git-checks.example.yml" .github/workflows/git-checks.yml
# Inspect the current branch, index and worktree; stop on unexpected changes.
git status
# Stage the named file(s) or their changes for the next commit.
git add README.md config/app.yaml .github/workflows/git-checks.yml
# Check the staged diff for whitespace errors before committing.
git diff --cached --check
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Add practice CI checks"
# Publish the named practice branch and configure its upstream.
git push -u origin feature/ci-checks
```

Open a PR targeting main in the browser. In its Checks tab, confirm the actual test SHA, whitespace check and required-file check. Wait for a successful run; if it fails, inspect the failing step before introducing another fault. GitHub Actions permissions and workflow availability depend on your practice account's settings.

### Controlled CI failure and recovery

Only in that feature branch, after a known-good run:

```bash
# Remove the required example file and stage its deletion to trigger a CI failure.
git rm config/app.yaml
# Create a commit from the staged changes with the stated message.
git commit -m "Demonstrate missing configuration check"
# Push the current branch's commits to its configured upstream after verifying the remote.
git push
```

Inspect the new PR check; the required-file check should fail. If it doesn't, confirm that the run tested the expected change, not an earlier revision. Recover the file from the known-good parent commit (if no other commits intervened):

```bash
# Restore the missing file from the known-good parent commit and stage it.
git restore --source=HEAD^ --staged --worktree config/app.yaml
# Inspect the staged content that will enter the next commit.
git diff --cached
# Create a commit from the staged changes with the stated message.
git commit -m "Restore required configuration"
# Push the current branch's commits to its configured upstream after verifying the remote.
git push
```

Verify a new successful run and its tested revision without claiming deployment. If unrelated commits intervened, identify the exact known-good SHA before restoring. Do not use the public examples repository for these experiments.

**Expected:** a green workflow confirms its configured checks only; it does not demonstrate an approval, a required branch rule or a deployment.


## Finish and retain the right state

Restore the required file and verify the next run. If finished, close or integrate the practice PR only as authorised; remove the workflow only if it belongs solely to your exercise. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 10](../chapter-10-final-project/README.md) · [Validation guide](../../docs/VALIDATION.md)

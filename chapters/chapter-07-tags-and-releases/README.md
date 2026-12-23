# 07 — Tags and releases

[All chapters](../../README.md#chapter-exercises) · [Setup](../../docs/SETUP.md) · [Troubleshooting](../../docs/TROUBLESHOOTING.md) · [Cleanup](../../docs/CLEANUP.md)

## Lab objective

Identify a source version with annotated tags, create a maintenance branch and patch tag without moving the earlier release.

**Success criteria:** `v1.0.0` still points to the original release after main advances; `v1.0.1` is built from the maintenance branch and the mistaken tag is gone.

**Where to run:** Your local terminal in a new `~/tags-lab` repository. Browser/remote operations are optional and need a separate empty practice remote. Never run these exercises in the public companion clone. Run one command at a time. A failed command is a reason to inspect the evidence, not blindly run the next line.


**Starting state:** a new, disposable `~/tags-lab` local directory. Verify that it does not already contain work.

```bash
# Change working directory to ~.
cd ~
# Create the named practice directory or required subdirectories; stop if an existing path contains work.
mkdir tags-lab
# Change working directory to tags-lab.
cd tags-lab
# Initialise a new local Git repository in this empty practice directory.
git init
# Name the initial branch main.
git branch -M main
# Write the specified practice content to the named file (overwrites existing content).
echo "App version 1" > app.txt
# Stage the named file(s) or their changes for the next commit.
git add app.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Initial commit"
# Create a new annotated tag pointing to the current commit with a release message.
git tag -a v0.1.0 -m "Initial development version"
# Inspect the annotated tag metadata and the commit it references.
git show v0.1.0
```

Create a release and inspect its source commit:

```bash
# Append the specified practice text to the named file.
echo "New feature" >> app.txt
# Stage the named file(s) or their changes for the next commit.
git add app.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Add new feature"
# Create a new annotated tag pointing to the current commit with a release message.
git tag -a v1.0.0 -m "Release version 1.0.0"
# Inspect the annotated tag metadata and the commit it references.
git show v1.0.0
# Peel the annotated tag to its underlying release commit SHA.
git rev-parse 'v1.0.0^{}'
```

Advance development without moving the existing tag:

```bash
# Append the specified practice text to the named file.
echo "Post-release development" >> app.txt
# Stage the named file(s) or their changes for the next commit.
git add app.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Continue development"
# Print the commit SHA currently referenced by main.
git rev-parse main
# Peel the annotated tag to its underlying release commit SHA.
git rev-parse 'v1.0.0^{}'
```

Create a patch release from the earlier release commit:

```bash
# Create a maintenance branch at the earlier release tag and switch to it.
git switch -c maintenance/1.0 v1.0.0
# Append the specified practice text to the named file.
echo "Bug fix" >> app.txt
# Stage the named file(s) or their changes for the next commit.
git add app.txt
# Create a commit from the staged changes with the stated message.
git commit -m "Fix critical bug"
# Create a new annotated tag pointing to the current commit with a release message.
git tag -a v1.0.1 -m "Patch version 1.0.1"
# Inspect the annotated tag metadata and the commit it references.
git show v1.0.1
# Visualise commit relationships, branches and tags in the local object graph.
git log --oneline --graph --decorate --all
# Read the specified file to verify its contents.
cat app.txt
```

Create and remove a mistaken local tag:

```bash
# Create a new annotated tag pointing to the current commit with a release message.
git tag -a v0.9.0 -m "Mistaken tag"
# List local tags.
git tag --list
# Delete only the deliberately mistaken local tag.
git tag -d v0.9.0
# List local tags.
git tag --list
```

**Optional hosted exercise:** Connect this directory to an *empty practice remote you own*. Replace `REMOTE_URL` with that URL, inspect it and publish only the intended tag:

```bash
# Configure origin with your verified empty hosted practice repository URL.
git remote add origin REMOTE_URL
# Inspect fetch and push destinations; confirm the approved practice owner and URL.
git remote -v
# Switch the current worktree to main after verifying it is safe.
git switch main
# Publish the named practice branch and configure its upstream.
git push -u origin main
# Publish only the selected annotated release tag to the verified practice remote.
git push origin v1.0.0
# List remote tag references and peeled annotated tag commit references.
git ls-remote --tags origin
```

If the optional hosted exercise is used, `git ls-remote --tags` normally shows an annotated tag object and its peeled `^{}` commit. Compare the peeled commit with `git rev-parse 'v1.0.0^{}'`. Publishing a tag may trigger an existing hosted workflow, so only use an empty disposable remote without deployment automation. **Expected:** v1.0.1 is based on v1.0.0, not newer development on main. A tag identifies a source commit; it is not proof of a build or deployment.


## Finish and retain the right state

Keep the release and maintenance tags for inspection; do not delete published tags simply to repeat the exercise. See [safe cleanup](../../docs/CLEANUP.md) for targeted removal after inspecting your work.

**Next:** [Chapter 8](../chapter-08-branch-protection/README.md) · [Validation guide](../../docs/VALIDATION.md)

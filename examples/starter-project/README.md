# Starter project

A small project for independent Git practice. Commit and edit these files only in a copied, disposable repository.

Files: `README.md`, `config/app.yaml`, `docs/notes.md`, `.gitignore`.

Run from the top level of the Git Team Workflows repository:

```bash
# Create a separate ignored practice clone with the starter files and first commit.
bash scripts/new-practice-repo.sh sample-one
# Inspect the generated practice repository without changing directories.
git -C practice/sample-one status
# Show the new practice project's initial commit.
git -C practice/sample-one log -1 --oneline
```

Expect a clean `practice/sample-one` repository with one initial commit and no hosted remote. The helper refuses to overwrite an existing destination. From the companion root, use `bash scripts/inspect-practice.sh practice/sample-one` to inspect its branch, remotes, history and worktree without modifying anything. Do not use the helper for chapters that specifically require an empty repository; it pre-populates the starter files.

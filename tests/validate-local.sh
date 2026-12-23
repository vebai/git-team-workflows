#!/usr/bin/env bash
# Run real local Git checks in a fresh sandbox, using only the file protocol.
# No public remotes, user Git configuration, or existing lab folders are used.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
command -v git >/dev/null || { echo 'Git is required.' >&2; exit 1; }
WORK="$(mktemp -d "${TMPDIR:-/tmp}/git-workflows-validation.XXXXXXXX")"
# Remove only the disposable directory created by this invocation.
trap 'rm -rf -- "$WORK"' EXIT
mkdir -p "$WORK/home" "$WORK/config"

# Clear inherited Git overrides, credentials and config; use a temporary HOME.
# Restrict Git transports to local file paths, preventing hosted pushes.
env -i PATH="$PATH" HOME="$WORK/home" XDG_CONFIG_HOME="$WORK/config" \
  GIT_CONFIG_NOSYSTEM=1 GIT_ALLOW_PROTOCOL=file GIT_TERMINAL_PROMPT=0 \
  LC_ALL=C GIT_MERGE_AUTOEDIT=no bash -s -- "$WORK" "$ROOT" <<'BASH'
set -euo pipefail
work="$1"; root="$2"
git config --global user.name 'Lab Validator'
git config --global user.email 'lab-validator@example.invalid'
git config --global init.defaultBranch main
git config --global commit.gpgsign false
git config --global tag.gpgsign false
git config --global core.hooksPath /dev/null

pass() { printf 'PASS: %s\n' "$1"; }
fail() { printf 'FAIL: %s\n' "$1" >&2; exit 1; }
clean() { [[ -z "$(git status --porcelain)" ]] || fail 'Expected a clean worktree'; }
new_repo() { git init -q -b main "$work/$1"; cd "$work/$1"; }
commit_file() { git add -- "$1"; git commit -qm "$2"; }

# Chapters 1–2: initial state, ignore rules and independent branch history.
new_repo first
printf '# Git Practice\n' > README.md
printf '*.log\n' > .gitignore
touch example.log
git add README.md .gitignore
git commit -qm 'Initial project setup'
git check-ignore -q example.log || fail 'Log should be ignored'
[[ "$(git ls-files | wc -l | tr -d ' ')" == 2 ]] || fail 'Expected exactly two tracked files'
main_sha="$(git rev-parse main)"
git switch -qc feature/add-team-notes
printf 'Team workflow notes\n' > team-notes.md
commit_file team-notes.md 'Add team notes file'
printf 'Use branches for separate work.\n' >> team-notes.md
commit_file team-notes.md 'Add branch workflow note'
[[ "$(git rev-list --count main..HEAD)" == 2 ]] || fail 'Expected two feature commits'
git switch -q main
[[ ! -e team-notes.md && "$(git rev-parse HEAD)" == "$main_sha" ]] || fail 'Main changed unexpectedly'
clean
pass 'Chapters 1–2: tracked/ignored files and branch isolation'

# Chapters 3–4 and 10: local bare remote and second clone simulate remote Git
# transport and integration, not hosted PR approvals or branch protection.
git init -q --bare -b main "$work/remote.git"
new_repo local
printf '# Remote Practice\n' > README.md
commit_file README.md 'Initial commit'
git remote add origin "$work/remote.git"
git push -q -u origin main
git clone -q "$work/remote.git" "$work/second"
cd "$work/second"
printf 'Remote change for pull practice.\n' >> README.md
commit_file README.md 'Remote edit'
git push -q origin main
cd "$work/local"
git fetch -q origin
! grep -q 'Remote change' README.md || fail 'Fetch changed the worktree'
git pull -q --ff-only origin main
grep -q 'Remote change' README.md || fail 'Pull did not update the worktree'
git switch -qc feature/add-note
printf 'This repository is connected to a remote.\n' >> README.md
commit_file README.md 'Update README'
printf 'Changes are reviewed before merging into main.\n' >> README.md
commit_file README.md 'Clarify remote connection note'
git push -q -u origin feature/add-note
cd "$work/second"
git fetch -q origin
git merge -q --ff-only origin/feature/add-note
git push -q origin main
cd "$work/local"
git switch -q main
git fetch -q origin
git merge -q --ff-only origin/main
grep -q 'Changes are reviewed' README.md || fail 'Integrated content missing'
clean
git tag -a v1.0.0 -m 'Release version 1.0.0'
git push -q origin v1.0.0
[[ "$(git rev-parse 'v1.0.0^{}')" == "$(git ls-remote origin 'refs/tags/v1.0.0^{}' | cut -f1)" ]] || fail 'Remote release commit mismatch'
pass 'Chapters 3–4 and 10: local-only fetch, push, integration and release tag'

# Chapter 5: compare merge/rebase commit IDs, then resolve a real conflict.
new_repo history
printf 'Base line\n' > notes.txt
commit_file notes.txt 'Initial commit'
git switch -qc feature/merge-test
printf 'Feature line\n' >> notes.txt
commit_file notes.txt 'Add feature line'
merge_sha="$(git rev-parse HEAD)"
git switch -q main
git switch -qc feature/rebase-test
printf 'Feature line\n' > rebase-note.txt
commit_file rebase-note.txt 'Add rebase feature line'
rebase_sha="$(git rev-parse HEAD)"
git switch -q main
printf 'Main branch update\n' > main.txt
commit_file main.txt 'Add main branch update'
git switch -q feature/merge-test
git merge -q --no-edit main
git merge-base --is-ancestor "$merge_sha" HEAD || fail 'Merge lost original commit'
git switch -q feature/rebase-test
git rebase -q main
[[ "$(git rev-parse HEAD)" != "$rebase_sha" ]] || fail 'Rebase did not replay the commit'
clean

new_repo conflict
printf 'Initial content\n' > file.txt
commit_file file.txt 'Initial commit'
git switch -qc feature/conflict
printf 'Feature branch content\n' > file.txt
commit_file file.txt 'Feature branch change'
git switch -q main
printf 'Main branch content\n' > file.txt
commit_file file.txt 'Main branch change'
if git merge feature/conflict > "$work/conflict.log" 2>&1; then fail 'Expected merge conflict'; fi
grep -q '^<<<<<<<' file.txt || fail 'Expected conflict markers'
printf 'Main branch content\nFeature branch content\n' > file.txt
commit_file file.txt 'Resolve merge conflict'
[[ "$(git show -s --format='%P' HEAD | wc -w | tr -d ' ')" == 2 ]] || fail 'Merge commit should have two parents'
clean
pass 'Chapter 5: merge, rebase and deliberate conflict recovery'

# Chapter 6: restore, unstage, amend, reset, reflog branch, revert and scoped clean.
new_repo recovery
printf 'Line 1\n' > file.txt
commit_file file.txt 'Initial commit'
printf 'Temporary change\n' >> file.txt
git restore file.txt
clean
printf 'Another change\n' >> file.txt
git add file.txt
git restore --staged file.txt
git diff --cached --quiet || fail 'File should be unstaged'
git diff --quiet && fail 'Unstaging should retain the edit'
git restore file.txt
printf 'Amend practice\n' >> file.txt
commit_file file.txt 'Wrong message'
wrong="$(git rev-parse HEAD)"
git commit -q --amend -m 'Add amend practice'
[[ "$(git rev-parse HEAD)" != "$wrong" ]] || fail 'Amend should replace the commit'
printf 'This will be undone\n' >> file.txt
commit_file file.txt 'Bad commit'
git reset --soft HEAD~1
git diff --cached --quiet && fail 'Soft reset should retain staged changes'
git reset -q --hard HEAD
clean
printf 'This commit will be lost\n' >> file.txt
commit_file file.txt 'Commit to recover'
lost="$(git rev-parse HEAD)"
git reset -q --hard HEAD~1
git reflog --format='%H' | grep -Fx "$lost" >/dev/null || fail 'Lost commit missing in reflog'
git branch recovered-work "$lost"
git show recovered-work:file.txt | grep -q 'This commit will be lost' || fail 'Lost file not recovered'
printf 'Revert this test edit\n' >> file.txt
commit_file file.txt 'Add edit to revert'
reverted="$(git rev-parse HEAD)"
git revert --no-edit HEAD
git merge-base --is-ancestor "$reverted" HEAD || fail 'Revert should retain history'
printf 'temporary\n' > scratch.tmp
git clean -nd | grep -q 'scratch.tmp' || fail 'Clean preview did not identify scratch.tmp'
git clean -q -fd -- scratch.tmp
clean
pass 'Chapter 6: scoped recovery, reflog, revert and cleanup'

# Chapter 7: tag stability and maintenance from the release, not current main.
new_repo tags
printf 'App version 1\n' > app.txt
commit_file app.txt 'Initial commit'
git tag -a v0.1.0 -m 'Initial development version'
printf 'New feature\n' >> app.txt
commit_file app.txt 'Add new feature'
git tag -a v1.0.0 -m 'Release version 1.0.0'
release="$(git rev-parse 'v1.0.0^{}')"
printf 'Post-release development\n' >> app.txt
commit_file app.txt 'Continue development'
[[ "$(git rev-parse 'v1.0.0^{}')" == "$release" ]] || fail 'Release tag moved'
git switch -qc maintenance/1.0 v1.0.0
printf 'Bug fix\n' >> app.txt
commit_file app.txt 'Fix critical bug'
git tag -a v1.0.1 -m 'Patch version 1.0.1'
[[ "$(git rev-parse 'v1.0.1^{}^')" == "$release" ]] || fail 'Patch is not based on the release'
! grep -q 'Post-release development' app.txt || fail 'Patch includes unrelated development'
git tag -a v0.9.0 -m 'Mistaken tag'
git tag -d v0.9.0 >/dev/null
if git rev-parse --verify --quiet refs/tags/v0.9.0 >/dev/null; then fail 'Mistaken tag remains'; fi
pass 'Chapter 7: annotated release and maintenance tags'

# Chapter 9: execute the workflow's actual file/whitespace checks locally.
new_repo ci
cp -R "$root/examples/starter-project/." .
git add -A
git commit -qm 'Initial practice files'
git diff --check "$(git hash-object -t tree /dev/null)" HEAD
test -f README.md
test -f config/app.yaml
git rm -q config/app.yaml
git commit -qm 'Demonstrate missing configuration check'
if test -f config/app.yaml; then fail 'Required-file check should fail'; fi
git restore --source=HEAD^ --staged --worktree config/app.yaml
git commit -qm 'Restore required configuration'
test -f config/app.yaml
git diff --check "$(git hash-object -t tree /dev/null)" HEAD
clean
pass 'Chapter 9: local equivalent of CI checks, deliberate failure and recovery'

# Verify helper scripts on a disposable copy, not the companion checkout.
mkdir "$work/helper-copy"
cp -R "$root/scripts" "$root/examples" "$work/helper-copy/"
cd "$work/helper-copy"
bash scripts/new-practice-repo.sh sample-one
bash scripts/inspect-practice.sh practice/sample-one >/dev/null
if bash scripts/new-practice-repo.sh sample-one >/dev/null 2>&1; then fail 'Helper overwrote existing project'; fi
pass 'Helper creates a starter repository and refuses overwriting it'
printf 'LOCAL VALIDATION: PASS (no hosted CI, PR, branch rules or external pushes)\n'
BASH

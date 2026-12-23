#!/usr/bin/env bash
# Offline integrity check; does not initialise, modify or push a Git repository.
set -euo pipefail
cd "$(dirname "$0")/.."

# Check syntax of existing helper scripts and this validation suite.
for script in scripts/*.sh tests/*.sh; do
  bash -n "$script"
done
printf 'Helper and validation script syntax: PASS\n'

# Check local Markdown links (not external websites), Bash code block syntax
# without executing the commands, and the required chapter/sample files.
python3 - <<'PY'
from pathlib import Path
import re
import subprocess

root = Path(".")
errors = []
chapters = sorted(root.glob("chapters/chapter-*/README.md"))
if len(chapters) != 10:
    errors.append(f"Expected 10 chapter READMEs, found {len(chapters)}")
for required in (
    "examples/starter-project/README.md",
    "examples/starter-project/config/app.yaml",
    "examples/starter-project/docs/notes.md",
    "examples/starter-project/.gitignore",
    "examples/ci/git-checks.example.yml",
    "scripts/new-practice-repo.sh",
    "scripts/inspect-practice.sh",
):
    if not (root / required).is_file():
        errors.append(f"Missing required file: {required}")
blocks = 0
for path in root.rglob("*.md"):
    if any(part in {".git", "practice", "runs", ".venv"} for part in path.parts):
        continue
    content = path.read_text(encoding="utf-8")
    for match in re.finditer(r"!?\[[^\]]+\]\(([^)]+)\)", content):
        target = match.group(1).split("#", 1)[0].split("?", 1)[0]
        if target and not target.startswith(("https://", "http://", "mailto:")):
            if not (path.parent / target).exists():
                errors.append(f"{path}: missing relative link {target}")
    for match in re.finditer(r"(?m)^[ \t]*```(?:bash|sh|shell)\n([\s\S]*?)^[ \t]*```", content):
        blocks += 1
        check = subprocess.run(
            ["bash", "-n"], input=match.group(1), text=True, capture_output=True
        )
        if check.returncode:
            errors.append(f"{path}: shell block syntax: {check.stderr.strip()}")
if errors:
    raise SystemExit("\n".join(errors))
print(f"Chapter files, sample files, relative links and {blocks} Bash code blocks: PASS")
PY
printf 'Static validation: PASS (no Git history or hosted changes)\n'

# Verify the companion repository

Run these optional checks from the cloned **companion repository root** in your local Bash-compatible terminal. Git, Bash and Python 3 are required for the full checks. They are independent of the manual chapter folders and never require a GitHub/GitLab login.

## 1. Check the files

```bash
# Check required example files, relative Markdown links and Bash syntax without executing labs.
bash tests/validate-files.sh
```

Expect a PASS for file/link/syntax checks. This does not prove hosted workflow behaviour.

## 2. Run isolated local Git validation

```bash
# Exercise real Git commands using temporary repositories and a local-only bare remote.
bash tests/validate-local.sh
```

The runner creates a fresh temporary sandbox, uses an isolated home/Git configuration, permits the local file transport only, checks expected outcomes and removes that sandbox at exit. It does not use existing practice folders, publish to GitHub/GitLab, modify your real Git configuration or enable rulesets. It stops on the first unexpected failure. Record the failing message and rerun after the smallest justified correction.

| Chapter | Local evidence checked | Still requires manual hosted verification |
|---|---|---|
| 1–2 | Ignore rules, initial commit, branch isolation | None for these local concepts |
| 3–4 | Local bare remote, fetch versus pull, push, integrated content | Hosted authentication, actual PR/MR, review and merge |
| 5 | Merge and rebase, conflict and two-parent recovery | Shared-history coordination |
| 6 | Restore, unstage, amend, soft/hard reset, reflog branch, revert, scoped clean | Judgement about real work and shared history |
| 7 | Annotated tag stability, patch release and mistaken local tag removal | Provider-specific release/tag publication behaviour |
| 8 | Not simulated as server enforcement | Actual ruleset/protection enforcement and rejected push |
| 9 | Required-file/whitespace checks locally; deliberate failure and restoration | CI runner, event, tested SHA, check status and required checks |
| 10 | Local-only feature integration and annotated tag transfer | Complete hosted review, approval, merge and release workflow |

The two helper scripts are also checked in a disposable copy. A PASS is evidence of the tested local scenarios, not an execution of every manual book command or confirmation of hosted permissions. For real hosted practice, follow the chapter guide in a repository you own, record the actual event/revision/output and do not use the public companion repository as a push destination.

Before sharing logs or screenshots, redact sensitive remote details, account information and credentials. Compare commit relationships and outcomes rather than expecting identical SHA values across machines.

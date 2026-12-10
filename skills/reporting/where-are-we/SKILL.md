---
name: where-are-we
description: Status of the current work in this repo, picking up from earlier agent sessions (Claude Code, Codex, or others). Use when the user asks "where are we", "what's next", "is it done", "what was I doing", or to check another session's progress.
---

Answer "where are we" quickly from cheap sources first. Never open whole transcripts.

1. **Git** (run together): `git branch --show-current`, `git status -sb | head -20`, `git log --oneline -8`, `git worktree list`, `gh pr list --author @me --state open --json number,title,headRefName,isDraft,statusCheckRollup --jq '.[] | "\(.number) \(.title) [\(.headRefName)]"'`, and `gh pr list --author @me --state merged --limit 5`.
2. **Handoffs** (if the user keeps them): newest 2 files in `~/.agent-handoffs/<repo name>/` or the repo's handoff folder (`ls -t | head -2`). Read the newest one.
3. **Project memory**: if your agent keeps project memory or notes, the entries from the last 3 days.
4. **Other sessions** (only if the user asks about another session or steps 1-3 don't explain the state). Codex: find the newest sessions for this folder:
   `rg -l --max-count 1 "\"cwd\":\"$PWD" ~/.codex/sessions | xargs ls -t | head -3`
   From each, extract only the user prompts and the final assistant message with `jq` or a short python script (cap at ~40 lines). Never cat the file.
5. **Claude Code sessions**: newest `*.jsonl` in `~/.claude/projects/<dir>/` (the dir is the project path with `/` replaced by `-`), same extraction: last 5 human prompts plus the last assistant text.

Reply in this shape, short:
- **Done:** what's merged or finished (with PR numbers)
- **In progress:** branch / worktree / open PR and its check status
- **Waiting on:** the user, a deploy, a reviewer
- **Next step:** one concrete action

Don't start doing the next step. Wait for the user.

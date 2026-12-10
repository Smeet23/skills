---
name: disk-cleanup
description: Free disk space on a Mac when it is low or a command fails with "No space left on device". Measures first, proposes, and deletes only what the user approves.
disable-model-invocation: false
---

## 1. Measure (read-only)

**Free space:** use `diskutil info / | grep "Container Free Space"` (or `diskutil apfs list`). Not `df -h /`: `/` is the sealed system volume, so its "used" figure is misleading. Also run `tmutil listlocalsnapshots /`: a large Preboot volume plus a `MSUPrepareUpdate` snapshot means a macOS update is staged (the user installs or cancels it, not you).

**Broad scan first, then drill into whatever is big.** Don't stop at the known list below; the biggest item is often one no list names.
- `du -sh ~/* ~/.[!.]* | sort -hr | head -20`
- `du -sh ~/Library/{Containers,Application\ Support,Caches,Group\ Containers}/* | sort -hr | head -15`
- `du -sh ~/Documents/* ~/Desktop/* ~/code/* 2>/dev/null | sort -hr` (plus wherever the user keeps repos), then per large repo: `du -sh <repo>/.git/* <repo>/.worktrees/*`
- `du -sh /Applications /Library /opt/homebrew /private/var/folders ~/.Trash`
- Use `setopt nullglob` (zsh) so one unmatched glob doesn't kill the whole command.

**Known suspects:**
- **Turborepo cache:** `<repo>/.git/turbo-cache` and `<repo>/.turbo` (it never evicts and can grow past 15 GB).
- **Build folders in every project**, not just worktrees: `find ~/Documents ~/Desktop -maxdepth 5 -type d \( -name node_modules -o -name .next -o -name .turbo -o -name .venv \) -prune`
- **Package caches:** `uv cache dir`, `pnpm store path`, `~/.npm/_cacache`, `~/Library/Caches/Homebrew`, `~/Library/Caches/ms-playwright`, `~/.cache/huggingface`, `~/.agent-browser/browsers`
- **Browser cache:** `~/Library/Caches/Google`
- **Docker:** `docker system df`, plus the real file size, `du -sh ~/Library/Containers/com.docker.docker/Data/vms/0/data/Docker.raw`
- **AI agent history:** old transcripts in `~/.claude/projects` and `~/.codex/sessions`, and agent scratch dirs in `/private/tmp` older than 3 days
- **Git worktrees** of each repo (`git worktree list`, `git worktree prune --dry-run -v` for stale records).

**Worktree status:** `git branch --merged` misses squash merges. For each worktree branch check:
- PR state: `gh pr list --head <branch> --state all`
- that the branch exists on the remote: `git ls-remote --heads origin <branch>`
- uncommitted changes: `git status --porcelain`
- any notes or agent memory saying a branch or worktree is kept on purpose or still in use by another session.

## 2. Propose

A numbered table: item, size, safe? (why), command. Biggest first.

**Mark NOT safe:** anything that could lose work or state:
- an unmerged or unpushed branch (removing the worktree folder is fine if the branch is kept; say so)
- uncommitted changes
- Docker volumes
- a running container
- browser profiles (`Application Support/Google`)
- AI agent history databases (unless the user asked to clear old transcripts).

## 3. Wait, re-check, then delete only what was picked

**Right before deleting, re-check.** Parallel sessions share this machine:
- Is a build or local CI run in progress? Don't clear the turbo cache during one.
- `pgrep -x "Google Chrome"`: don't clear the Chrome cache while Chrome runs; ask the user to close it.
- Is a `next dev`/`turbo` process running from a folder you're about to clear? Check its cwd with `lsof -a -p <pid> -d cwd`.

**Commands:**
- Worktrees: `git worktree remove` (never `rm -rf`, never `--force` without the user's word). It refuses a dirty worktree, which is the point: report it, don't force it. Keep the branch.
- Caches: `uv cache clean`, `pnpm store prune`, `npm cache clean --force`, `rm -rf` on `.git/turbo-cache`, `.next` and browser cache folders.
- Docker: `docker image prune -a -f`, `docker builder prune`. **Volumes only when the user explicitly names them:** first save `docker volume ls -q -f dangling=true` to the scratchpad, then `docker volume prune -a -f`. Never stop or remove containers.

## 4. Report

Container free space before vs after. Docker.raw gives space back lazily, so re-measure a few minutes later or suggest restarting Docker Desktop. Flag anything unexpected you noticed, e.g. a worktree that changed or containers that disappeared during the run (likely another session).

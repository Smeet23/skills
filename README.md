# Smeet's Skills

**Agent skills for engineers who ship, explain and report their work.**

Turn PRs into updates your manager and client can read, actually learn from the code your agent writes, design with a real system instead of defaults, and pick up where any session left off.

Plain `SKILL.md` folders, so they work with any coding agent that reads skills: Claude Code, Codex, Gemini CLI, Cursor, GitHub Copilot, opencode and more.

## Quick start

```bash
npx skills@latest add Smeet23/skills -g
```

Pick your agent(s) when asked, start a new session, and say *"where are we?"* in any git repo. That's it.

## Install

You need **Node.js** (a current LTS) for the `npx` method, or **git** for the clone method. Pick **one** method per agent; installing twice gives you every skill twice.

### Option 1: Any agent, with the `skills` CLI (recommended)

```bash
# Everywhere on your machine (most people want this)
npx skills@latest add Smeet23/skills -g

# Straight to specific agents, no prompts
npx skills@latest add Smeet23/skills -g -a codex claude-code cursor -y

# Only some skills
npx skills@latest add Smeet23/skills -g --skill teach-me present-work

# See what's in the repo first
npx skills@latest add Smeet23/skills --list
```

Without `-g`, skills install into the **current project only**.

Agent names for `-a`: `claude-code`, `codex`, `cursor`, `gemini-cli`, `github-copilot`, `opencode`, `windsurf`, `amp`, `cline`.

### Option 2: Claude Code plugin

Run inside Claude Code:

```
/plugin marketplace add Smeet23/skills
/plugin install smeet-skills@smeet-skills
```

Updates arrive through `/plugin`.

### Option 3: From a clone (to read or change the skills yourself)

```bash
git clone https://github.com/Smeet23/skills.git ~/smeet-skills
cd ~/smeet-skills
./install.sh --codex --claude              # ~/.codex/skills and ~/.claude/skills
./install.sh --dir ~/.gemini/skills        # any other agent's skills folder
```

`install.sh` creates links, so `git pull` updates every agent at once. Add `--copy` to copy the folders instead.

## Check it worked

Start a **new** agent session (skills load at startup), then:

- **Claude Code:** type `/` and look for `teach-me`, `where-are-we` and the rest.
- **Any agent:** ask *"what skills do you have?"*, or run `npx skills@latest ls -g`.

## Using the skills

You don't need to call them by name. Each skill loads by itself when your request matches it:

| Say this | Skill that runs |
| --- | --- |
| "where are we?" / "what was I doing?" | `where-are-we` |
| "write this PR up for my manager and the client" | `present-work` |
| "teach me this change" / "why did you do it this way?" | `teach-me` |
| "research vector databases and grill me" | `research-and-grill` |
| "design a pricing page in Figma" | `figma-designer` |
| "build a landing page for my app" | `landing-page-design` |
| "my disk is full" | `disk-cleanup` |

To force one, call it by name: type `/teach-me` in Claude Code, or say *"use the teach-me skill"* in any agent.

## Requirements per skill

| Skill | Needs |
| --- | --- |
| `where-are-we`, `present-work` | `git`, plus the [GitHub CLI](https://cli.github.com) logged in (`gh auth login`) for PR info |
| `research-and-grill` | an agent with web search |
| `figma-designer` | the Figma MCP server connected to your agent |
| `disk-cleanup` | macOS |
| `teach-me`, `landing-page-design` | nothing extra |

## Update and remove

| Method | Update | Remove |
| --- | --- | --- |
| `skills` CLI | `npx skills@latest update -g` | `npx skills@latest remove -g` |
| Claude Code plugin | `/plugin`, then update `smeet-skills` | `/plugin uninstall smeet-skills@smeet-skills` |
| Clone | `git pull` | `./install.sh --codex --claude --uninstall` |

## Troubleshooting

- **Skills don't show up:** start a new session. Agents read skills only at startup.
- **Installed, but only inside one project:** you left out `-g`. Run the command again with `-g`.
- **Every skill appears twice:** you installed with two methods. Remove one (see above).
- **`install.sh` says "skipped":** a folder with that name already exists in the agent's skills folder. Move it away, then run again.

## Why these skills exist

**Your work is only as good as how you explain it.** Agents make you ship faster, but managers and clients still need to know what changed and why it matters. The reporting skills turn PRs and diffs into updates that each audience can read.

**Shipping is not understanding.** When an agent writes the code, it's easy to merge something you couldn't rebuild yourself. The learning skills slow down at the right moments: walk through the change, name the concepts, then quiz you.

**Agents have no taste by default.** Ask for a landing page or a Figma screen and you get the average of the internet. The design skills give the agent a fixed, opinionated system to follow.

**Sessions forget.** Come back after a weekend, or switch from one agent to another, and nobody knows where things stand. `where-are-we` rebuilds the picture from git, PRs and earlier sessions.

## Reference

### Reporting
- **[present-work](skills/reporting/present-work/SKILL.md):** one piece of work, two versions: a technical update for your lead and a plain-language one for the client.
- **[where-are-we](skills/reporting/where-are-we/SKILL.md):** what's done, in progress and next in this repo, picked up from git, PRs and earlier sessions in any agent.

### Learning
- **[teach-me](skills/learning/teach-me/SKILL.md):** pair-programming walkthrough of a change or concept, with an exercise and check questions. `/teach-me review` quizzes you on your learning log.
- **[research-and-grill](skills/learning/research-and-grill/SKILL.md):** researches a topic on the web, then tests you with Socratic questions tied to your own codebase.

### Design
- **[figma-designer](skills/design/figma-designer/SKILL.md):** designs in Figma with real variables, text styles, auto layout and components on a fixed visual system.
- **[landing-page-design](skills/design/landing-page-design/SKILL.md):** structure, conversion copy, SEO and strict visual rules for landing pages and marketing UI.

### Utilities
- **[disk-cleanup](skills/utilities/disk-cleanup/SKILL.md):** frees disk space on a Mac. Measures first, proposes a table, deletes only what you approve.

## Contributing

Issues and ideas are welcome. See [SCOPE.md](SCOPE.md) for what belongs here.

## License

[MIT](LICENSE)

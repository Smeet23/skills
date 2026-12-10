# Skills

Agent skills for engineers who ship, explain and report their work.

Plain `SKILL.md` folders, so they work with any coding agent that reads skills: Claude Code, Codex, Gemini CLI, Cursor, Copilot, opencode and more.

## Install

**Any agent** (uses the open `skills` CLI):

```bash
npx skills@latest add Smeet23/skills
```

Add `-a <agent>` (for example `-a codex` or `-a cursor`) to pick the agent, or leave it out to choose interactively.

**Claude Code** (as a plugin, so updates arrive automatically):

```
/plugin marketplace add Smeet23/skills
/plugin install smeet-skills@smeet-skills
```

**From a clone** (links the skills, so `git pull` updates them):

```bash
git clone https://github.com/Smeet23/skills.git
cd skills
./install.sh --codex --claude        # or --dir <any agent's skills folder>
```

Pick one method per agent. Installing twice gives you every skill twice.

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

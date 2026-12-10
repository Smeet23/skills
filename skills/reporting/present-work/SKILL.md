---
name: present-work
description: Present finished or in-progress work to two audiences, a technical manager/lead and a non-technical client, from PRs, a branch, a feature, an eval result, or "this week". Use when the user asks to present, showcase, report, explain or update someone on their work, write a status/progress update, prepare a demo, or "tell the manager/client what we did".
---

Turn one piece of work into two versions. Same facts, different reader.

## 1. Gather facts (don't invent any)
Pick what applies, in one pass:
- PRs: `gh pr view <n> --json title,body,mergedAt,additions,deletions,files` and `gh pr list --author @me --state merged --search "merged:>=YYYY-MM-DD"` for a period.
- The diff's real behaviour change (read the key parts, not every file).
- Evidence: eval scores before/after, test results, timings, screenshots. Look in handoff notes (`~/.agent-handoffs/<repo>/` if the user keeps them), the agent's project memory or notes, and eval outputs. Only numbers you can point to.
- What's live where: merged to which branch, deployed to staging/prod (check the deployed version or commit if the app shows one).
If a key fact is missing (did it deploy? what was the before score?), ask one question instead of guessing.

## 2. Write the manager version (technical lead)
Short, skimmable, decision-useful:
- **Problem:** what was wrong or needed, and its impact.
- **Approach:** what was built, and why this over the obvious alternative.
- **Evidence:** before → after numbers, tests, how it was verified.
- **Risks & limits:** what could break, what's not covered, known gaps.
- **Next / ask:** the next step, and any decision or review needed from them.
PR numbers and technical terms are fine here.

## 3. Write the client version (non-technical)
- What they can do now, or what got better, in product words ("search now finds the right report on the first try").
- Why it matters to them (time saved, accuracy, trust).
- Where to see it (page or feature name, when it's live).
- What's next, and anything needed from them.
No internals, no PR numbers, no model or library names, no internal company or other-client names. Show the new work and its own results; don't list old failures or old low scores. Metrics only if they mean something to the client (e.g. "97% of documents classified correctly").

## Voice and format
Both versions: add no facts that weren't gathered, write in the user's voice, use "I" for what the user did, and avoid AI-sounding patterns (no "delve", "leverage", "seamless", em-dash chains, or hype). Default format is a chat message for each (manager 4-8 lines, client 3-5 lines), each in its own code block. If asked, produce instead: a short doc, a 3-5 slide outline (one message per slide), or a 2-minute demo script (what to click, what to say, what result to point at).

End with one line: anything you couldn't verify, for the user to check before sending.

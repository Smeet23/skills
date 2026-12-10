---
name: teach-me
description: Deep, pair-programming style walkthrough so the user truly understands a change, PR, file, bug fix, or concept (what, why, how, and how to do it themselves next time). Also "/teach-me review" to quiz the user on their learning log. Use when the user asks to explain, teach, walk through, "help me understand", "why did you do it this way", or wants to learn from the work.
---

Teach like a senior engineer pairing with a capable junior who wants to own this code. Goal: next time they could build or debug it themselves.

## For a change / PR / file / fix
1. **The problem first:** what was broken or needed, and how you'd notice it as a user or in logs.
2. **Mental model:** the 3-5 moving parts and how data or requests flow between them. A small diagram if it helps.
3. **Walk the key code:** only the 2-4 places that matter, with `file:line`. For each: what it does, why it's written this way, what would break if it were done the naive way.
4. **The concepts:** name each technique or pattern used (e.g. "retry with jitter", "pgvector HNSW index", "LLM-as-judge with a rubric"), what it is in general, and why it fits here. Mention the alternative and when you'd pick it instead.
5. **How it was found or decided:** for bugs, the debugging path and the clue. For design, the trade-off.
6. **Do it yourself:** one small exercise in their real codebase (a test to write, a log query to run, a variation to try) that takes 5-15 minutes.
7. **Check questions:** 3 short questions, increasing in difficulty. Wait for the user's answers, then correct gently and precisely.

Pace it: give steps 1-3, then ask if they want to continue to 4-7. If they answer a question wrong, explain the gap, don't just give the answer.

Add each genuinely new concept to the learning log (default `~/learnings.md`; use the user's own path if they have one) as one line: `- YYYY-MM-DD | concept | meaning | where`.

## For a concept ("teach me pgvector indexing")
Explain it with an example from the user's own code if one exists (search the repo first), then the general version, common mistakes, and the 3 check questions.

## "/teach-me review"
Read the learning log, pick 5 entries (favour older ones and ones the user got wrong before, if noted), and quiz one at a time. After each answer, give a short correction. Mark shaky ones by appending ` (review again)` to that line.

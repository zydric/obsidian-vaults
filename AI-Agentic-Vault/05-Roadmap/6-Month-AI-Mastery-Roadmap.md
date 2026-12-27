---
title: 6-Month AI Agentic Engineering Roadmap
created: 2026-11-28
tags: [roadmap, career, software-engineering, agentic-ai, build-in-public]
---

# 6-Month AI Agentic Engineering Roadmap (Nov 2026 – May 2027)

**Starting Point:** CS student (`CSIT342`, CIT-U), Linux/Hyprland user, high curiosity, just ran my first end-to-end agentic browser + documentation workflow.
**Destination (6 Months):** Confident AI-native software engineer who builds custom agents/MCPs/apps, understands systems deeply (not just vibes), and shares real builds publicly on X & GitHub.

---

## Month 1 (Dec 2026): Master Your Daily Driver & Context Hygiene
**Theme:** Stop using AI like Google Search; operate it like a junior-to-senior engineering team.
- [ ] Practice `/plan`, `/grill-me`, `/compact`, and `/learn` on real school & personal coding tasks.
- [ ] Write your first global `GEMINI.md` rule file capturing your Linux/Hyprland environment and coding style.
- [ ] Author **2 real personal Skills** (`~/.gemini/config/skills/`):
  1. `hyprland-capture` (clean single-monitor `grim -o HDMI-A-1` + Flatpak Chrome workflows).
  2. `cit-lab-report` (your exact Google Docs + `.docx` lab report formatter).
- [ ] Ship **2 tiny CLI or web micro-tools** and post short demo clips on X.

## Month 2 (Jan 2027): Tooling, APIs & Custom MCP Servers
**Theme:** Understand how agents talk to the real world.
- [ ] Learn the **Model Context Protocol (MCP)** specification (tools, resources, prompts, stdio vs. HTTP transport).
- [ ] Build **your own custom MCP server** (Python or TypeScript) — e.g., an MCP server for your **Obsidian vault** or your **Hyprland/Arch system toolkit** or a **Music/Bass practice tracker**.
- [ ] Write a `hooks.json` guardrail (e.g., auto-lint/format on file edits).
- [ ] Open-source your MCP server on GitHub + post a breakdown thread on X.

## Month 3 (Feb 2027): Build Agents From Scratch (No Magic Black Boxes)
**Theme:** Don't just *use* agents — know how to *build* the agent loop yourself.
- [ ] Use the **Gemini API** (structured JSON outputs, function/tool calling, streaming, multimodal vision).
- [ ] Build a clean **~200-line agent loop from scratch** in Python or TypeScript (LLM call → parse tool call → execute tool → feed result back → stop condition).
- [ ] Learn core agent patterns: **ReAct**, **Plan-and-Execute**, **Router**, **Evaluator-Optimizer**, and **Parallel Fan-Out**.
- [ ] Experiment with the **Antigravity Python SDK** / dynamic workflows (`run_workflow`).

## Month 4 (Mar 2027): Evals, Reliability & Retrieval (What Separates Pros from Hobbyists)
**Theme:** Anyone can build a cool demo; engineers make it *reliable*.
- [ ] Learn **Evals** (golden datasets, LLM-as-a-judge, deterministic assertions, regression testing prompts/tools).
- [ ] Compare **Long Context vs. RAG vs. Agentic Search** (grep/ripgrep + progressive disclosure) and benchmark token cost + latency.
- [ ] Add observability/tracing to an agent project (track tokens per run, failure modes, latency).
- [ ] Write a deep-dive technical post on X/blog: *"Why my agent failed 30% of the time — and how evals fixed it."*

## Month 5 (Apr 2027): Ship a Flagship Portfolio Project
**Theme:** Combine software engineering fundamentals + agentic AI into one undeniable product.
- [ ] Pick a real problem you actually care about (developer tool, Linux workflow agent, student study/lab assistant, or music/band collaboration tool).
- [ ] Architect it properly: clean backend, database, auth, CI/CD, automated tests, eval suite, and slick frontend.
- [ ] Deploy it live with a crisp README, architecture diagram, and 60-second demo video.

## Month 6 (May 2027): Compound & Build in Public
**Theme:** Become the builder others learn from.
- [ ] Launch your flagship project on X, GitHub, and dev communities.
- [ ] Review your 6 months of Obsidian notes and distill your best engineering lessons into a public guide/repo.
- [ ] Apply to internships / junior SWE / AI-engineer roles with **live shipped systems** (far stronger than any plain resume).

---

## Weekly Rhythm (Sustainable Alongside College)
- **Mon–Fri (20–30 min/day):** Use Antigravity deliberately on coursework & coding; save 1 insight/week to Obsidian.
- **Weekend (2–4 hrs):** Build 1 micro-experiment or advance your current Month milestone.
- **Sunday (15 min):** Post 1 short, honest build log on X (screenshot/clip + what you built + what broke + what you learned).

---

## Related Notes
- [[00-Home]]
- [[2026-11-28-First-Agentic-Browser-Run]]
- [[Antigravity-Architecture-and-Customizations]]
- [[Models-Context-and-Token-Economics]]
- [[Fundamentals-and-Prompting-Patterns]]

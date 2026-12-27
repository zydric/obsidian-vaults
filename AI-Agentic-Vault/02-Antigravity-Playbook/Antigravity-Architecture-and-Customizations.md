---
title: Antigravity Architecture & Customizations Playbook
created: 2026-11-28
tags: [antigravity, skills, rules, mcp, hooks, plugins, slash-commands]
---

# Antigravity Playbook: Architecture & Customizations

Google Antigravity is an **AI-first agentic development platform** available across four surfaces:
1. **Antigravity 2.0 App:** Desktop workspace for orchestrating parallel conversations, subagents, browser automation, scheduled tasks, and artifacts.
2. **Antigravity IDE:** AI-first code editor with inline lenses and sidebar chat.
3. **Antigravity CLI (`agy`):** Terminal-native TUI for fast repo work and shell-centric flows (`~/.gemini/antigravity-cli/settings.json`).
4. **Antigravity Python SDK:** Programmatic orchestration API for building custom agents and exposing custom tools.

---

## 1. The 5 Customization Pillars (How Pros Make Agents Feel "Superhuman")

The difference between a beginner and a power user on X isn't secret prompts — it's **persistent customizations** that encode their taste, tools, and workflows once and reuse them forever.

| Pillar | File / Location | When It Loads | Best Used For |
| :--- | :--- | :--- | :--- |
| **Rules** | `GEMINI.md`, `AGENTS.md`, `.agents/rules/*.md` | Always-on or model-decided, walking up from CWD to repo root | Coding conventions, stack choices, forbidden patterns, repo architecture |
| **Skills** | `skills/<name>/SKILL.md` (workspace `.agents/skills/` or global `~/.gemini/config/skills/`) | **Progressive Disclosure** — only name + description sit in context; full `SKILL.md` loads *only when relevant* | Multi-step runbooks, deployment flows, lab report templates, debugging SOPs |
| **MCP Servers** | `mcp_config.json` | Exposes external tools/resources to the model | Connecting to databases, Chrome DevTools, Figma, Linear, GitHub, Obsidian, custom APIs |
| **Plugins** | `plugins/<name>/plugin.json` | Installed/enabled as a single namespaced bundle | Packaging related Skills + Rules + MCP + Auth (e.g., `gdrive`, `gdocs`, `gmail`, `chrome-devtools`) |
| **Hooks** | `hooks.json` | Lifecycle events (e.g., before/after a tool runs) | Deterministic guardrails: auto-format on edit, block dangerous commands, log metrics |

> [!tip] Precedence Order (Highest → Lowest)
> 1. **Workspace Project** (`.agents/`, `GEMINI.md`, `AGENTS.md` walking up to `.git`)
> 2. **Declared Workspace JSON** (`skills.json`, `plugins.json`)
> 3. **Global Machine Config** (`~/.gemini/config/`)
> 4. **Built-in Customizations**

---

## 2. Slash Commands Cheat Sheet (When to Trigger Each)

| Command | When to Use It |
| :--- | :--- |
| `/plan` | Before writing code on any non-trivial feature — forces step-by-step architecture before edits. |
| `/grill-me` | **Underrated superpower.** Makes the agent interview *you* to resolve ambiguous requirements and design edge cases before building. |
| `/boost` | Complex engineering/research requiring deep reasoning, multiple perspectives, and rigorous verification. |
| `/goal` | Long-running autonomous tasks (e.g., overnight migrations or test-fix loops) where the agent shouldn't stop until the goal is verified. |
| `/teamwork` | Large multi-file or multi-discipline projects suited for parallel autonomous agents. |
| `/browser` | Live web navigation, UI interaction, visual testing, and authenticated web app workflows. |
| `/learn` | **Right after you solve a tricky setup or correct the agent** — persists the lesson into a reusable customization so you never repeat yourself. |
| `/compact` | When a conversation gets long and you want to summarize/compress context to save tokens and keep reasoning sharp. |
| `/schedule` | Recurring automations (cron) or delayed one-shot timers. |

---

## 3. Subagents & Workflows (Parallelism & Isolation)

Think of yourself as the **Tech Lead**, the main conversation as the **Coordinator**, and subagents as **Specialists** with isolated context windows:

- **`browser` subagent:** Operates the built-in webview browser (runs fast on Flash by default). Keeps dozens of messy DOM snapshots out of your main conversation's context!
- **`research` subagent:** Read-only explorer for broad codebase surveys or documentation digging without polluting your main context window.
- **`self` / Custom Subagents:** Isolated worker contexts for independent tasks (can even run in branched/shared git worktrees).
- **Dynamic Workflows (`run_workflow`):** When orchestration itself is code — fanning out over 20 files, running staged pipelines (`extract → analyze → synthesize`), or cross-checking results programmatically.

---

## 4. Official Live Docs (Always Fetch `.md` Mirrors!)
Every Antigravity docs page has a clean Markdown mirror at `<url>.md`:
- Index: `https://antigravity.google/llms.txt`
- Skills: `https://antigravity.google/docs/skills.md`
- Rules: `https://antigravity.google/docs/rules.md`
- Hooks: `https://antigravity.google/docs/hooks.md`
- MCP: `https://antigravity.google/docs/mcp.md`
- Plugins: `https://antigravity.google/docs/plugins.md`

---

## Related Notes
- [[00-Home]]
- [[Models-Context-and-Token-Economics]]
- [[Fundamentals-and-Prompting-Patterns]]

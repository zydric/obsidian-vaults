---
title: Real-World GEMINI.md Rule Boilerplates
created: 2026-11-28
tags: [templates, rules, gemini-md, antigravity, boilerplate]
---

# Real-World `GEMINI.md` Rule Boilerplates

> [!note] How Rules Work in Antigravity
> - Standalone `GEMINI.md` (or `AGENTS.md`) files have **no YAML frontmatter** and are **always active** for their directory and subdirectories.
> - **Global file:** `~/.gemini/config/GEMINI.md` (applies to every conversation on your machine).
> - **Project file:** `<repo-root>/GEMINI.md` (checked into git; overrides/extends global rules).
> - **Budget discipline:** Keep each file crisp and high-signal (hard cap is `24 KB` per file; total always-on rules budget is `20,000` tokens). Put bulky step-by-step runbooks in **Skills** (`SKILL.md`), NOT in `GEMINI.md`!

---

## Boilerplate 1: Global Machine Rules (`~/.gemini/config/GEMINI.md`)
*Copy this to `~/.gemini/config/GEMINI.md` and customize it as your setup evolves.*

```markdown
# Global Engineering Preferences (Zydric / Linux Hyprland)

## Machine & Environment
- OS: Linux (Arch-based) running Hyprland (Wayland) with Noctalia top bar.
- Monitors: `eDP-1` (left, laptop display), `HDMI-A-1` (right, primary external 1920x1080 display).
- Browsers: Primary logged-in Chrome is Flatpak (`/usr/bin/flatpak run com.google.Chrome`). Do not assume `xdg-open` opens Chrome.
- Full-screen monitor screenshots use `grim -o HDMI-A-1 <path>`.
- Obsidian vaults live in `~/Documents/` (e.g., `Hyprland-Vault`, `AI-Agentic-Vault`).

## Communication & Working Style
- Be concise, direct, and technical. Skip filler praise.
- When requirements are ambiguous or have major architectural tradeoffs, ask 2–3 sharp clarifying questions BEFORE editing code.
- Always verify outputs (run tests/linters for code; visually inspect rendered PNGs for docs/screenshots) before reporting done.

## Coding Standards
- Prefer simple, readable, idiomatic code over premature abstractions.
- Never hardcode secrets, tokens, or credentials; use environment variables.
- Leave unrelated code untouched — keep diffs focused on the task.
```

---

## Boilerplate 2: Project-Level Rules (`<repo>/GEMINI.md`)
*Drop this at the root of any coding project (Next.js, FastAPI, TypeScript, etc.) and fill in the brackets.*

```markdown
# Project Rules: <Project Name>

## Tech Stack
- Frontend: <e.g., React + TypeScript + Vite + Tailwind CSS>
- Backend: <e.g., Python 3.12 + FastAPI + Pydantic v2>
- Database: <e.g., PostgreSQL + Prisma / SQLAlchemy>
- Package manager: <e.g., pnpm / uv — NEVER mix npm and pnpm>

## Commands (Run These to Verify)
- Dev server: `<e.g., pnpm dev>`
- Typecheck: `<e.g., pnpm typecheck>`
- Lint/Format: `<e.g., pnpm lint>`
- Tests: `<e.g., pytest -q / pnpm test>`

## Architecture & Conventions
- API routes live in `src/routes/`; business logic lives in `src/services/` (keep route handlers thin).
- Validate all external inputs at boundaries using Zod / Pydantic schemas.
- All new features must include at least one unit or integration test.

## Forbidden Patterns
- Do NOT disable TypeScript rules (`@ts-ignore`, `any`) or skip failing tests to make CI green.
- Do NOT run destructive DB migrations or drop tables without explicit confirmation.
```

---

## Why This Works So Well
Notice what's **in** `GEMINI.md` vs. what's **not**:
- **IN `GEMINI.md`:** Stable facts the agent needs in *every* conversation (your OS/monitors, exact test commands, forbidden patterns).
- **NOT in `GEMINI.md`:** Long step-by-step procedures only used once in a while — put those in [[Example-Skill-Pack|Skills (`SKILL.md`)]] so they cost **0 tokens** until triggered!

---

## Related Notes
- [[00-Home]]
- [[Antigravity-Architecture-and-Customizations]]
- [[Example-Skill-Pack]]

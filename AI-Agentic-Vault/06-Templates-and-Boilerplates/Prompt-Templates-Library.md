---
title: Real-World Prompt Templates Library
created: 2026-11-28
tags: [templates, prompts, context-engineering, boilerplate]
---

# Real-World Prompt Templates Library

Copy, tweak the `<placeholders>`, and paste directly into Antigravity. Notice how every template specifies **Goal**, **Context/References**, **Hard Constraints**, and **Verification** — never just a vague wish.

---

## 1. Spec-First Feature Build (Best Everyday Coding Prompt)
*Tip: Pair with `/plan` first if the feature touches 3+ files.*

```text
Goal: Build <feature name> so that <exact user-visible outcome>.

Context & References:
- Relevant files: @src/path/to/file.ts, @src/path/to/existing-pattern.ts
- Follow the exact coding style and error-handling pattern used in @src/path/to/existing-pattern.ts.

Hard Constraints:
- Do NOT add new npm/pip dependencies without asking first.
- Keep functions small and pure; no speculative abstractions.
- Preserve backwards compatibility for existing endpoints/tests.

Verification:
- Run the typechecker, linter, and unit tests after editing.
- Add at least 2 unit tests covering the happy path and edge cases.

Before writing code: If anything is ambiguous or has major tradeoffs, ask me up to 3 clarifying questions first.
```

---

## 2. One-Shot Browser + Screenshot + Lab Report Prompt
*This is the optimized version of what we did in [[2026-11-28-First-Agentic-Browser-Run]] — bundles all constraints upfront to save 5+ turns.*

```text
Goal: Complete the following tasks in my ServiceNow instance, capture full-screen screenshots, and generate a formatted lab report.

Environment & References:
- Instance URL: <URL> (pause at login so I can sign in in the browser pane)
- Reference format: Inspect my Google Doc `Abel_Module12_13` in Drive first.
- Output folder: ~/Documents/ServiceNow_Portal/<folder_name>/

Tasks to Execute:
1. <Task 1 details + any personal info needed>
2. <Task 2 details>

Screenshot Requirements (CRITICAL):
- Full single-monitor capture on `HDMI-A-1` via `grim -o HDMI-A-1` (NOT dual monitor, NOT built-in browser viewport).
- Must show Noctalia top bar (date & time) and Chrome address bar (PDI URL) with zero browser-use glow.
- For direct-URL screens, open them in my logged-in Flatpak Chrome (`/usr/bin/flatpak run com.google.Chrome "<url>"`), wait for load, capture, and visually verify each PNG.
- For interactive screens (impersonation/scrolling), guide me step-by-step and capture when I say "capture".

Document Formatting:
- Create paged Google Doc `<DocTitle>` + export `.docx` to the output folder.
- Header: `ABEL, Zydric Q.    CSIT342 - G1    <Date>`
- Centered 16pt bold Arial TITLE, consistent `#000000` black everywhere.
- Stepped indentation (`indentStart` + `indentFirstLine`): 0pt Tasks (14pt bold), 20pt Subsections (12pt bold), 38pt Captions (10.5pt italic), `keepWithNext: true`.
- Export page PNGs and visually verify layout before finishing.
```

---

## 3. Root-Cause Debugging Prompt (Stops Agents From Guessing)

```text
Bug Symptom:
<Paste exact error message or attach screenshot>

Reproduction Steps:
1. <Step 1>
2. <Step 2>

Instructions:
1. Reproduce the failure first (run the failing command/test or inspect logs).
2. Trace the actual root cause — do NOT slap a try/catch band-aid on the symptom.
3. Explain the root cause in 2–3 sentences, then apply the minimal clean fix.
4. Re-run the reproduction + full test suite to verify the fix and confirm zero regressions.
```

---

## 4. Codebase Onboarding / Architecture Map (Use When Opening a New Repo)

```text
Explore this repository and give me a concise developer onboarding brief:
1. Tech stack, entry points, and how the app starts locally.
2. High-level architecture (request/data flow from UI → API → DB) as a Mermaid flowchart.
3. Key directories and what each owns (table format).
4. Where tests live and the exact commands to build, lint, and test.
5. Top 3 gotchas or non-obvious conventions in this repo.
```

---

## 5. Pre-PR Code Review & Simplification Prompt

```text
Review my current git diff (`git diff`) as a strict senior engineer:
- Catch logic bugs, race conditions, security issues, and edge cases.
- Flag over-engineering, dead code, or duplicated logic that can be deleted.
- Group findings by severity: [Blocker], [Should Fix], [Nit].
- For each finding, cite exact file + line numbers and propose the concrete fix.
```

---

## 6. X (Twitter) Build-in-Public Post Drafter

```text
Read my session note @01-Session-Logs/<note>.md (or recent git commits) and draft 2 options for an X post:
- Option A: Punchy single post (< 280 chars) to pair with a 20-second demo video/screenshot.
- Option B: Short 3-part builder breakdown (Problem → What I built & real bug I hit → Key takeaway).

Voice constraints:
- Sound like a real CS student / Linux tinkerer sharing honest engineering notes.
- NO cringe hype words ("game-changer", "mind-blown", "10x revolutionary", excessive emojis).
- Include at least 1 concrete technical detail (command, architecture choice, or bug fixed).
```

---

## Related Notes
- [[00-Home]]
- [[Fundamentals-and-Prompting-Patterns]]
- [[Example-GEMINI-Rule]]
- [[Example-Skill-Pack]]

---
title: My First Agentic Browser Run (ServiceNow Portal Labs)
date: 2026-11-28
tags: [reflection, milestone, browser-use, antigravity, servicenow]
---

# 2026-11-28 — My First Agentic Browser Run

> [!quote] The Realization
> What normally takes **2–4 hours** of manual clicking, form filling, screenshotting, and Google Docs formatting was completed end-to-end in **~45 minutes** using **Antigravity + Gemini 4 Neon + Browser Subagent + Linux (`grim`) + Google Docs CLI**.
>
> AI today isn't just a chatbot that answers questions — it is an **execution engine** that can operate browsers, call APIs, inspect its own visual output, catch its own bugs, and deliver finished artifacts.

---

## 1. What Actually Happened (End-to-End Pipeline)

1. **Workspace & Context Setup:**
   - Created `~/Documents/ServiceNow_Portal/mod14_16/`.
   - Connected to Google Drive & Google Docs via the `gdrive` and `gdocs` plugins to inspect my previous submission (`Abel_Module12_13`) so the agent understood my exact formatting conventions upfront.
2. **Browser Agent Execution (4 ServiceNow Tasks):**
   - Delegated live UI execution to Antigravity's built-in **Browser Subagent** (running on a fast Flash model).
   - Handled authentication cleanly via **Human-in-the-Loop**: the agent paused at the ServiceNow login screen so I signed in directly (zero passwords pasted in chat), then resumed in the same authenticated session.
   - Executed & verified all 4 tasks:
     1. **Service Portal Announcement** (Title, 5 facts, `fa-bolt` glyph, verified on `/sp`).
     2. **Catalog Item & User Criteria** (created `Abel User Criteria`, applied to `Apple iPhone 13` under *Available For*, verified visible for `Abel Tuter` and blocked for `Beth Anglin`).
     3. **5-Step Guided Tour** (built & published `TOUR0000024` on Employee Center `/esc`, verified stepping `1/5` → `5/5`).
     4. **Page Route Map** (created `abel_page_1` & `abel_page_2`, routed `abel_page_1` → `abel_page_2`, verified URL stayed `/sp?id=abel_page_1` while rendering Page 2).
3. **Hybrid Full-Monitor Capture Pipeline (`Hyprland` + `Flatpak Chrome` + `grim`):**
   - Requirement: Full-screen screenshots showing **Noctalia top bar (date & time)** + **Chrome address bar (PDI URL)** with **zero browser-use glow**.
   - Solution: Decoupled *execution* (built-in browser subagent) from *presentation* (my real logged-in Chrome on `HDMI-A-1`). Opened direct URLs via `/usr/bin/flatpak run com.google.Chrome "<url>"` and captured cleanly via `grim -o HDMI-A-1`.
4. **Automated Documentation & Visual Self-Verification:**
   - Built `Abel_Module14_16` in Google Docs, embedded all 13 screenshots, applied a 77-op + 26-op `gdocs mutate batch` formatting pass (centered `TITLE`, stepped indentation `0pt → 20pt → 38pt`, consistent `#000000` Arial, `keepWithNext`), exported `.docx`, and visually inspected rendered PNG pages.

---

## 2. Real Bugs Caught by Verification Loops (Key Lesson!)

Every single bug we hit today was caught **only because we inspected the actual output** instead of assuming a command succeeded:

| What Went Wrong | How We Caught It | Fix |
| :--- | :--- | :--- |
| `grim` captured **both** monitors (`eDP-1` + `HDMI-A-1`) plus Antigravity overlapping Chrome | Opened `01_Task1_Announcement_Record.png` and looked at it | Moved Antigravity to `eDP-1` and used `grim -o HDMI-A-1` |
| `xdg-open` routed URLs to **Brave** instead of logged-in **Google Chrome** | Inspected `02_Task1_Announcement_Portal.png` and saw the tab hadn't changed | Checked `hyprctl clients` + `ps` → found Flatpak Chrome → used `flatpak run com.google.Chrome` |
| `Apple iPhone 13` form wasn't scrolled down to **Available For** yet | Visually verified `03_Task2_...png` right after capture | Scrolled to bottom tab and re-captured cleanly |
| `gdocs insert-image-from-file --alt-title` errored on alt-text API | Checked exit code & `list-images` count | Dropped `--alt-title`, skipped already-inserted image #1, inserted #2–#13 cleanly |
| `indentStart` alone caused a **hanging indent** in Google Docs (1-line headings stayed flush left!) | Exported `page_1_v2.png` and visually inspected it | Set **both** `indentStart` AND `indentFirstLine` in `updateParagraphStyle`, verified in `page_1_v3.png` |

> [!important] Takeaway for Software & Agentic Engineering
> **Never trust "Command exited with code 0" as proof of visual or behavioral correctness.** Always close the loop with a deterministic check (read screenshot, render page, run test, check DOM).

---

## 3. How We Could Optimize This 3× Next Time

1. **Give Constraints & Preferences Upfront (One Rich Spec Prompt):**
   - Next time, bundle the instance URL, personal facts, screenshot requirements (`HDMI-A-1`, Noctalia bar, PDI URL), and formatting rules (centered title, `#000000` Arial, stepped indentation) in message #1. Saves 4–5 back-and-forth turns.
2. **Turn Repeat Patterns into a Reusable `SKILL.md`:**
   - Use `/learn` or author a personal skill in `~/.gemini/config/skills/` for:
     - `hyprland-chrome-capture` (always use `flatpak run com.google.Chrome` + `grim -o HDMI-A-1` + verify image).
     - `cit-lab-report-gdocs` (standard CIT-U header, centered 16pt bold Arial `TITLE`, `0/20/38pt` `indentStart` + `indentFirstLine`, `#000000`, `keepWithNext`, auto-export `.docx`).
3. **One-Pass Styled Doc Creation:**
   - Instead of `import-md` → insert images → restyle pass #1 → indent fix pass #2, generate the styled Google Doc in one `gdocs mutate batch` spec + image pass from the start.
4. **Use Slash Commands Deliberately:**
   - `/plan` before complex multi-stage builds.
   - `/compact` when a long session finishes one phase and moves to another so context stays lean and fast.

---

## Related Notes
- [[Antigravity-Architecture-and-Customizations]]
- [[Models-Context-and-Token-Economics]]
- [[Fundamentals-and-Prompting-Patterns]]
- [[6-Month-AI-Mastery-Roadmap]]

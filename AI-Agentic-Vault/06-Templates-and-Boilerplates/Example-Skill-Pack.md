---
title: Real-World Antigravity Skill Boilerplates (SKILL.md)
created: 2026-11-28
tags: [templates, skills, skill-md, antigravity, boilerplate]
---

# Real-World Antigravity Skill Boilerplates (`SKILL.md`)

Skills are reusable runbooks stored in:
- **Global (all projects):** `~/.gemini/config/skills/<skill-name>/SKILL.md`
- **Project-only (shared via git):** `<repo>/.agents/skills/<skill-name>/SKILL.md`

### Standard Skill Folder Layout
```text
~/.gemini/config/skills/<skill-name>/
├── SKILL.md          # Required: YAML frontmatter (name, description) + concise steps
├── scripts/          # Optional: Helper bash/python scripts (deterministic!)
├── references/       # Optional: Bulky docs/specs loaded only when needed
└── examples/         # Optional: Sample inputs/outputs
```

> [!tip] The Secret to Great Skills
> The **`description`** field in YAML frontmatter is what the agent reads to decide *when* to activate the skill. Write it in third-person and list clear trigger conditions ("Use when the user asks to...").

---

## Skill Example 1: `cit-lab-report` (Your Lab Report Formatter!)
Save as `~/.gemini/config/skills/cit-lab-report/SKILL.md`:

```markdown
---
name: cit-lab-report
description: >-
  Formats and exports CIT-U CSIT342 lab activity reports in Google Docs and .docx
  from a folder of labeled screenshots. Use when the user asks to document lab
  screenshots, build a Module lab report, or match Abel_Module12_13 formatting.
---

# CIT-U Lab Report Generator

Build clean, publication-grade paged Google Docs and `.docx` exports from a folder of numbered lab screenshots.

## Document Standards
- **Page mode:** Paged (`--pageless=false`) — never pageless.
- **Header line (index 1):** `ABEL, Zydric Q.\t\t   \t  CSIT342 - G1 \t\t\t\t<MM/DD/YYYY>` (`Arial`, `11pt`, `#000000`).
- **Title:** `TITLE` named style, `CENTER` aligned, `Arial`, `16pt`, **bold**, `#000000`.
- **Visual Hierarchy (always set BOTH `indentStart` AND `indentFirstLine` to prevent hanging indents):**
  - Task Headings (`HEADING_2`, `1.`–`N.`): `0pt` indent, `Arial`, `14pt`, **bold**, `#000000`, `keepWithNext: true`.
  - Subsections (`HEADING_3`, `A.`–`Z.`): `20pt` indent, `Arial`, `12pt`, **bold**, `#000000`, `keepWithNext: true`.
  - Captions (`NORMAL_TEXT`): `38pt` indent, `Arial`, `10.5pt`, *italic*, `#000000`, `keepWithNext: true`.
  - Screenshots: `CENTER` aligned, `spaceAbove: 4pt`, `spaceBelow: 10pt`.

## Procedure
1. Read the `gdocs` skill first and verify Google account sign-in via `list_plugin_accounts`.
2. Inspect the target screenshot folder and draft a concise, accurate outline (`Task → Subsection → Caption`).
3. Create the paged Google Doc (`gdocs mutate import-md <md> --title "<Title>" --pageless=false`).
4. Insert screenshots in order via `gdocs mutate insert-image-from-file <DOC_ID> <file> --after "<unique caption>"` (omit `--alt-title` to avoid suggestion-mode API errors).
5. Apply the hierarchy styling in a single atomic `gdocs mutate batch` call using `updateParagraphStyle` and `updateTextStyle`.
6. Export `.docx` to the screenshot folder (`gdocs readonly export <DOC_ID> --format docx -o <path>`).

## Verification (Required)
- Export page 1 & page 2 as PNG (`gdocs readonly export <DOC_ID> --format png --page 1 -o ...`) and inspect them with `read_file`.
- Confirm: centered black title, visible stepped indentation (`0pt → 20pt → 38pt`), pure `#000000` font, and zero orphaned headings/captions.
```

---

## Skill Example 2: `hyprland-chrome-capture` (Clean Full-Monitor Screenshots!)
Save as `~/.gemini/config/skills/hyprland-chrome-capture/SKILL.md`:

```markdown
---
name: hyprland-chrome-capture
description: >-
  Captures clean single-monitor full-screen screenshots on Hyprland (Wayland)
  showing the Noctalia top bar and Flatpak Google Chrome address bar with zero
  browser-use glow. Use when the user needs full-monitor browser screenshots
  with visible URL bar and system clock.
---

# Hyprland + Flatpak Chrome Full-Screen Capture

## Prerequisites
- Confirm monitors via `hyprctl monitors | grep -E "Monitor|at "` (primary browser monitor is `HDMI-A-1`; keep Antigravity on `eDP-1`).
- Confirm Chrome Flatpak app (`com.google.Chrome`) is open and logged in on `HDMI-A-1`.

## Procedure
1. For any direct URL that requires no manual clicks:
   - Open directly in the existing Chrome session:
     `/usr/bin/flatpak run com.google.Chrome "<URL>"`
   - Wait 6–8 seconds for heavy web apps (e.g., ServiceNow) to finish rendering.
   - Capture synchronously: `grim -o HDMI-A-1 "<output_path.png>"`
2. For screens requiring user interaction (scrolling, impersonating, clicking):
   - Open the base URL in Chrome, tell the user the exact UI action, and capture when they reply "capture".

## Verification (Required)
- Inspect EVERY captured PNG with `read_file` immediately after capture.
- Verify: single monitor only (`1920x1080`), Noctalia clock visible, full URL bar visible, page fully loaded (not spinner/wrong tab), and no overlapping windows.
```

---

## Try It Yourself (5-Minute Exercise)
1. Pick one of the two skills above.
2. Create the folder in `~/.gemini/config/skills/<name>/` and save `SKILL.md`.
3. Open a fresh Antigravity conversation and ask it to do that task — watch it automatically discover and follow your skill!

---

## Related Notes
- [[00-Home]]
- [[Antigravity-Architecture-and-Customizations]]
- [[Example-GEMINI-Rule]]
- [[Example-Hooks-and-MCP]]

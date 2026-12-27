---
title: Real-World Hooks (hooks.json) & MCP Server Boilerplates
created: 2026-11-28
tags: [templates, hooks, mcp, python, antigravity, boilerplate]
---

# Real-World Hooks & MCP Server Boilerplates

These are **schema-accurate Antigravity configurations** you can study, drop into `.agents/` or `~/.gemini/config/`, and customize.

---

## Part 1: Lifecycle Hooks (`hooks.json`)

**Where it lives:** `<repo>/.agents/hooks.json` or `~/.gemini/config/hooks.json`
**How it works:** Antigravity pipes a camelCase JSON payload to your script's `stdin`, and your script prints a JSON decision to `stdout`.

### Example `hooks.json` (Safety Gate + Auto-Formatter)
```json
{
  "shell-safety-gate": {
    "enabled": true,
    "PreToolUse": [
      {
        "matcher": "run_command",
        "hooks": [
          {
            "type": "command",
            "command": "python3 ./scripts/safety_gate.py",
            "timeout": 5
          }
        ]
      }
    ]
  },
  "post-edit-formatter": {
    "enabled": true,
    "PostToolUse": [
      {
        "matcher": "edit_file|write_file",
        "hooks": [
          {
            "type": "command",
            "command": "python3 ./scripts/auto_format.py",
            "timeout": 15
          }
        ]
      }
    ]
  }
}
```

### Matching `PreToolUse` Script (`scripts/safety_gate.py`)
Blocks obviously destructive shell commands before they ever run:

```python
#!/usr/bin/env python3
import json
import re
import sys

payload = json.load(sys.stdin)
cmd = payload.get("toolCall", {}).get("args", {}).get("CommandLine", "")

BLOCKED_PATTERNS = [
    r"rm\s+-rf\s+/(?:\s|$)",
    r"git\s+push\s+.*--force",
    r"DROP\s+DATABASE",
]

for pattern in BLOCKED_PATTERNS:
    if re.search(pattern, cmd, re.IGNORECASE):
        print(json.dumps({
            "decision": "deny",
            "reason": f"Blocked by safety_gate.py: matched dangerous pattern `{pattern}`."
        }))
        sys.exit(0)

# Safe command -> let Antigravity's normal policy decide ("allow" or "ask")
print(json.dumps({"decision": "allow"}))
```

### Matching `PostToolUse` Script (`scripts/auto_format.py`)
Auto-formats Python files with `ruff` right after the agent edits them:

```python
#!/usr/bin/env python3
import json
import subprocess
import sys

payload = json.load(sys.stdin)
path = payload.get("toolCall", {}).get("args", {}).get("Path", "")

if path.endswith(".py"):
    subprocess.run(["ruff", "format", path], check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

# PostToolUse always returns {}
print("{}")
```

---

## Part 2: MCP Servers (`mcp_config.json`)

**Where it lives:** `~/.gemini/config/mcp_config.json` (global) or `plugins/<name>/mcp_config.json`.
Antigravity supports **Stdio** (local script/binary) and **Streamable HTTP** (remote `/mcp` endpoint).

### Example `mcp_config.json`
```json
{
  "mcpServers": {
    "obsidian-vault": {
      "command": "python3",
      "args": ["/home/zdrco/Projects/obsidian-mcp/server.py"],
      "env": {
        "VAULT_DIR": "/home/zdrco/Documents/AI-Agentic-Vault"
      }
    },
    "remote-docs-mcp": {
      "url": "https://mcp.example.com/mcp"
    }
  }
}
```

---

## Part 3: Your First Custom MCP Server (~35 Lines of Python!)

Want to demystify MCP forever? This tiny server lets any MCP-compatible agent (including Antigravity!) search and read your Obsidian vault as native tools.

**Install once:** `pip install mcp` (or `uv add mcp`)
**Save as:** `~/Projects/obsidian-mcp/server.py`

```python
#!/usr/bin/env python3
import os
from pathlib import Path
from mcp.server.fastmcp import FastMCP

VAULT = Path(os.environ.get("VAULT_DIR", "~/Documents/AI-Agentic-Vault")).expanduser().resolve()
mcp = FastMCP("obsidian-vault")


@mcp.tool()
def list_notes() -> list[str]:
    """List all markdown note paths inside the Obsidian vault."""
    return sorted(str(p.relative_to(VAULT)) for p in VAULT.rglob("*.md"))


@mcp.tool()
def search_notes(query: str) -> list[dict]:
    """Case-insensitive keyword search across all markdown notes in the vault."""
    q = query.lower()
    hits = []
    for md in VAULT.rglob("*.md"):
        text = md.read_text(encoding="utf-8", errors="ignore")
        if q in text.lower():
            hits.append({"path": str(md.relative_to(VAULT)), "matches": text.lower().count(q)})
    return sorted(hits, key=lambda h: h["matches"], reverse=True)[:15]


@mcp.tool()
def read_note(relative_path: str) -> str:
    """Read a markdown note by its vault-relative path."""
    target = (VAULT / relative_path).resolve()
    if not str(target).startswith(str(VAULT)) or not target.is_file():
        return f"Error: note not found or outside vault: {relative_path}"
    return target.read_text(encoding="utf-8")


if __name__ == "__main__":
    mcp.run()  # Defaults to stdio transport!
```

> [!tip] Look How Simple MCP Really Is
> No black magic! Just normal Python functions decorated with `@mcp.tool()`, clear type hints, and a docstring (the LLM reads the docstring to know when and how to call your tool).

---

## Related Notes
- [[00-Home]]
- [[Antigravity-Architecture-and-Customizations]]
- [[6-Month-AI-Mastery-Roadmap]]

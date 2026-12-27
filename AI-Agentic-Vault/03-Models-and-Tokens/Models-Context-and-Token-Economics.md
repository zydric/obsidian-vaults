---
title: Models, Context Windows & Token Economics
created: 2026-11-28
tags: [models, gemini, tokens, context-engineering, economics]
---

# Models, Context & Token Economics

Understanding **how models think** and **how tokens are billed/consumed** is one of the fastest ways to jump ahead of 95% of casual AI users.

---

## 1. How Token Usage Actually Works in an Agentic Loop

LLMs are **stateless**. They do not "remember" your conversation natively — on every single turn, the harness re-sends the **entire conversation history** (system prompt + tool schemas + every past message + every tool output) back into the model.

> [!warning] The Quadratic Cost Curve
> If your conversation has 50,000 tokens of history and you take 20 tiny single-step turns, you process `~1,000,000` input tokens.
> If you batch work, isolate noisy exploration into subagents, and `/compact` between phases, you do the **exact same work** in a fraction of the tokens *and* with higher accuracy!

### Why Bloated Context Hurts Quality (Not Just Cost)
- **"Context Rot" / Signal-to-Noise Dilution:** Stuffing 100k tokens of raw logs, unrelated files, and dead-end attempts makes even frontier models miss subtle constraints.
- **Keep Context Clean:**
  1. **Use Skills (Progressive Disclosure)** instead of dumping huge instructions into global rules.
  2. **Delegate noisy exploration** (DOM scraping, huge repo searches) to subagents so only the concise summary returns to your main thread.
  3. **Start a fresh conversation or run `/compact`** whenever you switch to an unrelated task.
  4. **Never paste 2,000-line error logs** if a 30-line stack trace + file path is enough — let the agent read targeted line ranges.

---

## 2. Model Routing: Choosing the Right Model & Effort Level

Top agentic engineers don't use one model for everything — they **route tasks by cognitive complexity**:

| Tier | Examples (Google / Gemini Family) | Strengths | Best Used For |
| :--- | :--- | :--- | :--- |
| **Ultra-Fast / Lite** | Flash-Lite tier | Minimal latency & cost | High-volume classification, extraction, formatting, simple batch scripts |
| **Fast Workhorse** | **Gemini Flash** tier | Fast, strong tool-calling, great vision & browser speed | Browser automation (`browser` subagent), quick lookups, routine edits, multi-file fan-out |
| **Deep Reasoning / Frontier** | **Gemini Pro** & **Gemini 4 Neon** (Medium / High thinking) | Deep architectural reasoning, multi-step planning, tricky bug root-causing, system design | Planning (`/plan`), subtle debugging, complex refactors, orchestrating subagents, writing high-signal docs/specs |

### Thinking Effort (Low / Medium / High)
- **Medium effort:** Sweet spot for most interactive coding, tool orchestration, and day-to-day building (fast + smart).
- **High effort:** Dial up when doing architecture design, hard algorithmic/concurrency bugs, security reviews, or strategic planning — where spending extra reasoning tokens saves hours of wrong turns.

---

## 3. Input vs. Output vs. Cached Tokens (Mental Model)
- **Input tokens:** Everything sent *to* the model (prompts, files read, tool outputs, images). Usually much cheaper than output tokens, and **prefix caching** makes repeated stable prefixes (system prompt, unchanged earlier turns) far cheaper and faster.
- **Output tokens (including thinking tokens):** Everything the model *generates*. Pricier and slower (token-by-token autoregressive decoding).
- **Images:** Converted into visual tokens (typically hundreds to a couple thousand tokens per image). Worth every token when visually verifying UI/docs, wasteful if attached unnecessarily on every turn.

---

## Related Notes
- [[Antigravity-Architecture-and-Customizations]]
- [[Fundamentals-and-Prompting-Patterns]]
- [[6-Month-AI-Mastery-Roadmap]]

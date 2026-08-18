# end-session — an AI agent's session-closing ritual

> A "learning between sessions" mechanism: the next session starts with lessons and checklists already known, instead of stepping on the same rakes again.

## The problem

An AI agent working with you on a project loses context between sessions. Mistakes you've already worked through (a wrong command, an overreach in edits, mixed-up paths) happen again — simply because each new conversation starts from a blank slate.

## What the skill does

Run it at the end of a working session (`/end-session`) and it turns the conversation into long-term memory:

1. **Session summary** — a compact recap: what was done, what's half-finished, what mistakes occurred.
2. **Context saturation check** — if the session was long, it suggests compacting before the next one.
3. **Forensics** — scans the whole conversation for signs of mistakes:
   - "no", "remove it", "roll back" → the agent did something it shouldn't have;
   - a command failed not on the first try → a foreseeable mistake;
   - "better do X" → the first choice was suboptimal;
   - "we already discussed this" → the agent forgot a previous lesson.
   - Each finding becomes a rule: **"When \<situation\> → DON'T \<what went wrong\> → INSTEAD \<what to do right\>"**.
4. **Memory write** — lessons and decisions are saved to long-term memory files tagged with an error category (`code-overreach`, `assumption-failure`, `premature-action`, …). No duplicates: a similar case updates the existing memory instead.
5. **Indexes** — updates `MEMORY.md` (the memory pointer) and `SESSION_LESSONS.md` (checklists like "before touching code, check…"), both loaded at the start of the next session.
6. **Final report** — which lessons were extracted, how many memory files were created/updated.

## Installation

### Claude Code

Option A — clone and run the installer:

```bash
git clone https://github.com/BonzoIvan/end-session-skill.git
cd end-session-skill
./install.sh
```

Option B — a single command, no cloning:

```bash
mkdir -p ~/.claude/skills/end-session && curl -fsSL https://raw.githubusercontent.com/BonzoIvan/end-session-skill/main/skills/end-session/SKILL.md -o ~/.claude/skills/end-session/SKILL.md
```

The installer never clobbers an existing skill: if `SKILL.md` already exists, it saves a backup first.

### Other agents (Codex, Cursor, OpenCode, etc.)

The format is deliberately plain text. Copy the content of [`skills/end-session/SKILL.md`](skills/end-session/SKILL.md):
- **Codex** — into the agent instructions or `AGENTS.md` as a workflow;
- **Cursor** — as a rule in `.cursor/rules/`;
- **any agent with file-based instructions** — paste the text into the system prompt or an instructions file.

The skill is not tied to any specific harness. Steps 4–6 use the first available memory mechanism: the agent's built-in memory → a `memory/` directory in the project root → a single-file `SESSION_LESSONS.md` fallback. The frontmatter at the top of `SKILL.md` is only needed by Claude Code; it doesn't interfere with the rest of the text.

## Usage

At the end of a working session, type:

```
/end-session
```

The agent shows the summary, extracts lessons from the conversation and writes them to memory. Done — the next session starts with checklists and rules instead of repeating the same mistakes.

## Customization

- **Checklists** in the `SESSION_LESSONS.md` template — fill in your project's server commands and paths on first use.
- **Error categories** (step 3.3) — extend the list with your own tags; they become tags in the memory files.
- **Language** — the output templates are in Russian; switch them to your working language if you prefer.

## Repository structure

```
├── README.md                      ← this file in Russian (RU)
├── README.en.md                   ← English version
├── install.sh                     ← installer for Claude Code
└── skills/end-session/SKILL.md    ← the skill itself (canonical text)
```

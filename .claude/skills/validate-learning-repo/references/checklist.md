# Validation checklist

## Structure
- Do all paths mentioned in markdown files exist?
- Do example repo trees match actual folders and files?
- Are Claude files under `.claude/`, GitHub/Copilot files under `.github/`, Codex files under `.codex/`, and cross-agent skills under `.agents/skills/`?
- Does `AGENTS.md` include the `## Commands` section this repo requires? (repo convention, not an `AGENTS.md` format requirement)

## Agent quality
- Does each agent have a clear purpose?
- Is the description specific enough to trigger the right usage?
- Are tool permissions appropriate for the role?

## Skill quality
- Does each skill have a clear `description` that says what it does and when to use it?
- Is `SKILL.md` focused, with heavier detail moved to supporting files?
- Do referenced files actually exist?

## Teaching quality
- Are examples concrete instead of generic?
- Are explanations tied to this repository's actual structure?
- Are equivalent Claude, GitHub, and Codex concepts clearly separated?
- Does the repo practice match what it teaches in `README.md`, `LEARN.md`, and `AGENTS.md`, including required sections and commands?

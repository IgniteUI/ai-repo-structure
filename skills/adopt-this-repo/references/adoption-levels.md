# Adoption levels

Use the smallest level that solves the real problem.

## Minimal

Use this for most repos first.

- Must-have:
  - `README.md`
  - `AGENTS.md`, which Claude Code, GitHub Copilot, and Codex all read
- Good-to-have:
  - a tool-specific file only when that tool needs its own guidance: `CLAUDE.md` (starting with an `@AGENTS.md` import) or `.github/copilot-instructions.md`. Also add it for Claude Code before v2.1.277, or for Copilot surfaces that do not read `AGENTS.md`, such as Copilot Chat on GitHub.com or in Visual Studio.
  - one scoped instruction file if one part of the repo needs special guidance
- Optional:
  - `skills/` only if there is one repeated user-facing workflow

Choose `minimal` when the target repo mostly needs clear broad rules, not an AI subsystem.

## Practical

Use this when the team already relies on AI tooling and wants a reusable setup without adopting every advanced layer.

- Must-have:
  - everything in `minimal`
  - a tool-specific file for each tool the team uses that needs its own guidance
- Good-to-have:
  - one or two scoped instruction files
  - one shared skill in `skills/`
  - one internal skill for the tool the team actively uses
- Optional:
  - one cross-agent skill in `.agents/skills/` if both Codex and Copilot should discover it
  - one custom agent for a real repeated role such as review, docs, or maintenance
  - hook support scripts
  - optional hook configs

Choose `practical` when the target repo has real repeated workflows and more than one contributor or tool path. Agents are useful here, but they should usually come after the broad instructions and first useful skills are already working.

## Full

Use this only when the target repo is intentionally building a full internal AI maintainer layer.

- Must-have:
  - the `practical` level
  - `.claude/`, `.github/`, or `.codex/` internals for the tools the team uses, matching active workflows
- Good-to-have:
  - dedicated agents for review, docs, maintenance, or handoffs
  - multiple internal skills with references and scripts
- Optional:
  - hook configs and support scripts for supported runtimes

Choose `full` when the target repo is mature enough to maintain specialist agents, workflow packs, and optional automation over time.

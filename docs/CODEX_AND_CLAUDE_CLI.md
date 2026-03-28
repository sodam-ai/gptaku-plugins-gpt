# GPTaku For Codex And Claude CLI

This fork is primarily maintained for GPT and Codex usage.
Claude CLI support is still included, but it is secondary in this fork.

## Upstream And Fork

- Upstream source: [fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins)
- GPT-first Codex adaptation fork: [sodam-ai/gptaku_plugins](https://github.com/sodam-ai/gptaku_plugins)

## What This Fork Adds

- `scripts/build-codex-skills.ps1`
  Builds Codex skill adapters from `plugins/**/SKILL.md`.
- `scripts/install-codex-skills.ps1`
  Installs the generated Codex skills into `%USERPROFILE%\.codex\skills`.
- `scripts/test-dual-setup.ps1`
  Checks the local Codex and Claude CLI setup.
- `scripts/claude-with-gptaku.cmd`
  Starts Claude CLI with GPTaku plugins loaded.
- `codex/SKILLS_INDEX.md`
  Maps generated Codex skills to source plugin directories.

## Codex First

This fork should be used mainly like this:

1. Install Codex skills:

```powershell
.\scripts\install-codex-skills.cmd
```

2. Verify setup:

```powershell
.\scripts\test-dual-setup.cmd
```

3. Restart Codex CLI.

4. Use GPTaku skills in natural language.

Examples:

- `Use prd and interview me for my startup idea.`
- `Use gptaku-show-me-the-prd and ask questions first.`
- `Use gptaku-deep-research-main and research this market.`
- `Use gptaku-pumasi and split this large task across subagents.`

## Important Codex Behavior

- In Codex, GPTaku workflows are mainly `skills`, not slash commands.
- `prd` is a short alias for `gptaku-show-me-the-prd`.
- The Codex PRD workflow is intended to start with interview questions first.
- If a workflow does not appear as a command menu item, it may still be installed and working as a skill.

## Claude CLI

Claude CLI support remains available for users who want the original plugin-style behavior.

Start it with:

```powershell
.\scripts\claude-with-gptaku.cmd
```

## Release Scope

When preparing a release or a durable GitHub push for this fork, the minimum release set should include:

- root `README` files in all four languages
- `LICENSE`
- `scripts/`
- `docs/`
- `codex/`

This helps the next session continue safely without missing setup or documentation context.

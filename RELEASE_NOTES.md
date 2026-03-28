# Release Notes

## v0.3.0 — 2026-03-28

### Summary

Major documentation upgrade. All four language README files completely overhauled from ~410 lines to 1,150–1,220 lines each, with comprehensive beginner guides, complete Table of Contents, detailed per-plugin documentation, Codex skills reference table, recommended learning path, and expanded troubleshooting.

Upstream source:
- [fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins)

Fork and Codex-focused release target:
- [sodam-ai/gptaku_plugins](https://github.com/sodam-ai/gptaku_plugins)

### What Changed In This Release

#### Documentation

- Added full Table of Contents with anchor links to all README files (4 languages)
- Added "Complete Beginner's Guide" section — terminal opening, Node.js install, API key setup, step-by-step for people who have never used a terminal
- Added "All 9 Plugins — Complete Guide" section — each plugin gets its own subsection with plain-language explanation, when to use, how it works, and 3 example prompts
- Added "Codex Skills Reference" — full table of all 21 skills with invocation examples
- Added 4-week "Recommended Learning Path" progression table with checklist
- Expanded "Troubleshooting" from 4 to 12+ FAQ entries with root causes and fix commands
- Added "Security Notes" expanded section covering API key safety, Google permissions, conversation data, and repository safety for maintainers
- Added "File Reference" section with annotated directory tree
- Synchronized all four language files (English, Korean, Japanese, Simplified Chinese) to identical section structure
- All technical terms explained with plain-language definitions in parentheses
- Added user-type matrix to "Who Is This For" section

#### Coverage

- README.md: 1,153 lines (previously 411 lines)
- README.ko.md: 1,218 lines (previously 411 lines)
- README.ja.md: 1,181 lines (previously 411 lines)
- README.zh-CN.md: 1,162 lines (previously 411 lines)

### Release Safety Checklist

- No personal local paths included
- No API tokens, secrets, or private credentials included
- All scripts verified against current repository state
- All four language files synchronized in structure and content
- Push target: `https://github.com/sodam-ai/gptaku_plugins`

---

## v0.2.0 — 2026-03-28

### Summary

Major documentation overhaul. All four language README files completely rewritten for real-world service use, with comprehensive beginner guides, security notes, and a new ChatGPT direct-use path (no installation required).

Upstream source:
- [fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins)

Fork and Codex-focused release target:
- [sodam-ai/gptaku_plugins](https://github.com/sodam-ai/gptaku_plugins)

### What Changed In This Release

#### Documentation

- Completely rewrote all four language README files (English, Korean, Japanese, Simplified Chinese)
- Added GitHub badges to all README files (license, fork source, GPT-first, Codex-ready)
- Added "What Are GPT and Codex?" beginner explanation section to all language versions
- Added "Path B: Use GPTaku with ChatGPT (No Installation Required)" for users who want immediate access without setup
- Added copy-paste starter prompts section for complete beginners
- Expanded workflow pack table with "Best For" column
- Added Security Notes section with specific guidance for maintainers
- Added prominent Fork Notice section with upstream credit in all languages
- Enforced GPT and Codex as primary paths throughout all documentation
- Synchronized section structure across all four language versions

#### Security

- Added security notice: no data collection, no external server communication
- Added maintainer guidelines: no secrets, tokens, or personal paths in commits
- Clarified push target (fork only, not upstream) in all language guides

### User-Facing Highlights

- **Zero-install path**: New users can now start immediately using ChatGPT without installing anything
- **Clearer beginner onboarding**: Copy-paste prompts work out of the box
- **Better language parity**: All four README files now have identical section structure
- **GPT/Codex primary**: Claude paths moved to secondary position throughout all docs

### Release Safety Checklist

- No personal local paths included
- No API tokens, secrets, or private credentials included
- All scripts verified against current repository state
- All four language files synchronized in structure and content
- Push target: `https://github.com/sodam-ai/gptaku_plugins`

---

## v0.1.0 — Initial Release

### Summary

Initial GPT-first fork and Codex adaptation of GPTaku.

Upstream source:
- [fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins)

Fork and Codex-focused release target:
- [sodam-ai/gptaku_plugins](https://github.com/sodam-ai/gptaku_plugins)

### Included In This Release

- English, Korean, Japanese, and Simplified Chinese root README files
- `SoDam AI Studio` root license notice
- Codex adapter build and install scripts
- Codex skill index and generated adapter layer
- Dual CLI setup test scripts
- GPT-first operational documentation

### Key User-Facing Changes

- Added Codex skill generation for GPTaku plugin workflows
- Added short alias `prd` for the Codex PRD workflow
- Updated the Codex PRD workflow to start with interview questions first
- Rewrote root documentation for non-developers and natural-language-first users
- Shifted documentation emphasis toward GPT, Codex, MCP, skills, plugins, and subagents

### Release Safety Notes

- Generated Codex skill documents use repo-relative source paths instead of local absolute machine paths
- The repository is pushed to the fork, not to upstream
- Review files before release to avoid personal local paths, secrets, or private machine details

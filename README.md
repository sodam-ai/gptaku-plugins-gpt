# GPTaku Plugins

[English](./README.md) | [한국어](./README.ko.md) | [日本語](./README.ja.md) | [简体中文](./README.zh-CN.md)

> **AI workflow packs for ChatGPT, OpenAI Codex CLI, and Claude CLI — no coding required.**
> Plan, build, research, and automate with nothing but plain language.

[![License: SoDam AI Studio](https://img.shields.io/badge/License-SoDam%20AI%20Studio-blue.svg)](./LICENSE)
[![Fork of fivetaku/gptaku_plugins](https://img.shields.io/badge/Fork%20of-fivetaku%2Fgptaku__plugins-green.svg)](https://github.com/fivetaku/gptaku_plugins)
[![GPT First](https://img.shields.io/badge/GPT-First-orange.svg)](https://github.com/sodam-ai/gptaku_plugins)
[![Codex Ready](https://img.shields.io/badge/Codex-Ready-blueviolet.svg)](https://github.com/openai/codex)

---

## Table of Contents

1. [Fork Notice](#fork-notice)
2. [What Is GPTaku Plugins?](#what-is-gptaku-plugins)
3. [Beginner Promise](#beginner-promise)
4. [The 4 Core Building Blocks](#the-4-core-building-blocks)
   - [1. Plugins](#1-plugins)
   - [2. Skills](#2-skills)
   - [3. MCP (Model Context Protocol)](#3-mcp-model-context-protocol)
   - [4. Subagents](#4-subagents)
5. [Who Is This For?](#who-is-this-for)
6. [What You Can Do Without Writing Code](#what-you-can-do-without-writing-code)
7. [Quick Start: 3 Paths](#quick-start-3-paths)
   - [Path A: Codex CLI (Recommended)](#path-a-codex-cli-recommended)
   - [Path B: ChatGPT — No Installation Required](#path-b-chatgpt--no-installation-required)
   - [Path C: Claude CLI](#path-c-claude-cli)
8. [Complete Beginner's Guide](#complete-beginners-guide)
9. [Copy-Paste Starter Prompts](#copy-paste-starter-prompts)
10. [All 9 Plugins — Complete Guide](#all-9-plugins--complete-guide)
    - [show-me-the-prd](#1-show-me-the-prd)
    - [deep-research](#2-deep-research)
    - [pumasi](#3-pumasi)
    - [kkirikkiri](#4-kkirikkiri)
    - [git-teacher](#5-git-teacher)
    - [docs-guide](#6-docs-guide)
    - [vibe-sunsang](#7-vibe-sunsang)
    - [skillers-suda](#8-skillers-suda)
    - [nopal](#9-nopal)
11. [Codex Skills Reference](#codex-skills-reference)
12. [Recommended Learning Path](#recommended-learning-path)
13. [Troubleshooting](#troubleshooting)
14. [Security Notes](#security-notes)
15. [File Reference](#file-reference)
16. [License](#license)
17. [Upstream Credit](#upstream-credit)

---

## Fork Notice

This repository is maintained at **[sodam-ai/gptaku_plugins](https://github.com/sodam-ai/gptaku_plugins)**.

It is a **GPT-first fork** of the original [fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins). The upstream project created the foundational plugin structure and workflows. This fork extends it with:

- ChatGPT (GPT-4o and beyond) as the primary supported path
- Full OpenAI Codex CLI skill layer with `gptaku-` prefixed commands
- Claude CLI as a supported secondary path
- 9 production-ready plugins covering planning, research, building, and automation
- Beginner-first documentation in 4 languages (English, Korean, Japanese, Simplified Chinese)
- Interview-first behavior enforced in all planning workflows

All original work is credited. See [Upstream Credit](#upstream-credit) at the bottom.

---

## What Is GPTaku Plugins?

GPTaku Plugins is a **collection of ready-made AI workflow packs**.

Think of it as a toolbox of superpowers you hand to your AI assistant. Instead of figuring out the right way to ask your AI to do complex things, GPTaku Plugins gives your AI a set of detailed instructions, step-by-step procedures, and smart behaviors — all pre-written for you.

You pick a plugin, tell your AI to use it, and start working in plain everyday language.

**Here is a simple analogy:**

Imagine you hired a very capable assistant, but they are so talented that you are not sure how to get the best out of them. GPTaku Plugins is like handing your assistant a detailed job manual for each type of task — writing a product plan, doing research, managing Google Calendar, learning Git, and more. The assistant reads the manual and immediately becomes an expert in that area, ready to guide you through every step.

**What GPTaku works with:**

| Tool | What it is | Path |
|------|-----------|------|
| **ChatGPT (GPT-4o)** | OpenAI's AI chat at chat.openai.com | Primary |
| **OpenAI Codex CLI** | Command-line AI coding assistant by OpenAI | Recommended |
| **Claude CLI** | Anthropic's command-line AI assistant | Supported |

---

## Beginner Promise

> **You do not need to write a single line of code to use GPTaku Plugins.**

This project is designed from the ground up for people who:

- Have never opened a terminal (the black text window on a computer) before
- Do not know what a "repository," "command line," or "API" means
- Only know how to type in chat boxes
- Are just starting their journey with AI tools

Every technical term in this document is explained in plain language the first time it appears. Every step that requires a terminal command is written out exactly as you should type it, with a plain-language explanation of what that step does.

If you can copy and paste text, you can use GPTaku Plugins.

---

## The 4 Core Building Blocks

Before diving into the plugins, here are the four key ideas that power everything in GPTaku. These are simple concepts — the technical-sounding names are the only intimidating part.

### 1. Plugins

**In plain language:** A plugin is a packaged set of pre-written instructions that teaches your AI assistant how to behave for a specific type of job.

When you activate a plugin, you are handing your AI a detailed job guide. The AI reads it and immediately knows what questions to ask you, what steps to follow, and how to format its responses.

Think of it like installing a new skill book into your AI's brain — specifically for that one category of task.

> **Real example:** The `git-teacher` plugin teaches your AI to explain Git (a file-versioning system used by developers) using everyday analogies like "cloud folder." No technical knowledge is assumed on your part.

**Why plugins matter for you:** Without plugins, you have to figure out the right prompts yourself through trial and error. With plugins, the hard thinking is already done. You just describe what you want.

---

### 2. Skills

**In plain language:** A skill is a shortcut command. Instead of typing a long, complicated instruction every time you want to start a task, you type one short command and the AI knows exactly what to do.

Skills are the "speed dial" buttons of AI workflows. In GPTaku Plugins, all skills start with `gptaku-` so you can always identify them at a glance. There is also a short alias `prd` for the most commonly used skill.

> **Real example:** Instead of typing "Please help me create a product requirements document by interviewing me about my idea and then organizing the answers into a professional structured plan," you just run the skill `gptaku-show-me-the-prd` and the interview starts automatically.

**Where skills live:** Skills are small text files stored in your Codex CLI or Claude CLI configuration. When you run the install script (explained in Quick Start), all skills are set up for you automatically. You never need to touch the files.

---

### 3. MCP (Model Context Protocol)

**In plain language:** MCP is a standardized way for AI assistants to connect to external tools and services in real time — like a universal plug socket that lets your AI reach out to the real world.

Imagine your AI assistant is a very smart person sitting in a sealed room with no internet. MCP is the system of doors that lets them reach out to look up live documentation, check your Google Calendar, read your files, search databases, and interact with software they would otherwise have no access to.

> **Real example:** Without MCP, if you ask your AI "how do I configure React Router v7?", it might give you an answer based on old training data that is outdated or wrong. With MCP, the `docs-guide` plugin fetches the actual current official React Router documentation and explains it from there — accurate and up to date.

**In GPTaku, MCP is used by:**
- `docs-guide` — fetches live, current official documentation for any software tool or library
- `nopal` — connects to your Google Workspace (Gmail, Calendar, Drive, etc.) to take real actions

---

### 4. Subagents

**In plain language:** A subagent is a helper AI that the main AI creates to work on a specific part of a big task — like a team leader splitting work among team members, all working at the same time.

When you ask an AI to do something complex, doing everything one step at a time can be slow and limited. Subagents let the main AI split work into parallel pieces (happening simultaneously), dramatically speeding up results and increasing depth.

> **Real example:** When you use the `deep-research` plugin to research a topic, the main AI acts as a research director. It creates multiple subagent researchers, each exploring a different angle of your topic at the same time — one checking recent news, one checking academic sources, one checking counterarguments — and then synthesizes their findings into one report.

**In GPTaku, subagents are used by:**
- `pumasi` — parallel coding with multiple Codex CLI subagents building different parts simultaneously
- `deep-research` — multiple agents searching and verifying from different sources
- `kkirikkiri` — building entire AI teams where each team member is a specialized subagent

---

## Who Is This For?

| You are... | GPTaku helps you... |
|-----------|---------------------|
| A complete beginner who has never coded | Get started safely with `git-teacher`, `vibe-sunsang`, and `show-me-the-prd` |
| An idea person who doesn't know how to build | Turn ideas into plans with `show-me-the-prd`, then build with `pumasi` |
| A vibe coder (you code only with natural language) | `pumasi`, `kkirikkiri`, and `skillers-suda` are purpose-built for you |
| A researcher who needs deep, verified information | `deep-research` does multi-source, multi-agent research for you |
| A content creator, writer, or entrepreneur | `show-me-the-prd` + `docs-guide` + `vibe-sunsang` |
| A business person who uses Google Workspace | `nopal` automates Gmail, Calendar, Drive, and Sheets with plain language |
| A self-learner growing as an AI-powered creator | `vibe-sunsang` provides personalized mentoring and growth coaching |

---

## What You Can Do Without Writing Code

| Task you want to do | Plugin to use | What you say to start |
|--------------------|--------------|-----------------------|
| Turn a rough idea into a real product plan | `show-me-the-prd` | "I have an idea for…" |
| Research any topic with verified sources | `deep-research` | "Research [your topic] for me" |
| Build software using only natural language | `pumasi` | "Build me a tool that…" |
| Create an AI team for a complex project | `kkirikkiri` | "I need a team to help me…" |
| Learn Git and GitHub for the first time | `git-teacher` | "Explain Git like I've never heard of it" |
| Get accurate official documentation explained | `docs-guide` | "How does [tool name] work?" |
| Get personalized AI mentor coaching | `vibe-sunsang` | "Help me grow as a vibe coder" |
| Design your own custom AI workflow | `skillers-suda` | "I want to create a skill that…" |
| Automate Gmail, Calendar, Drive, or Sheets | `nopal` | "Schedule a meeting for tomorrow at 3pm" |

---

## Quick Start: 3 Paths

Choose the path that matches your situation. If you are not sure where to start, use **Path B** — it requires no installation and works immediately.

---

### Path A: Codex CLI (Recommended)

**Best for:** People who want full power — parallel subagents, all skills, and the complete GPTaku experience.

**What is Codex CLI?** It is a program made by OpenAI that you run by typing text commands in a terminal window. It gives you an AI assistant that can not only chat with you but also run code, create files, and coordinate multiple AI workers (subagents) at once.

**What is a terminal?** A terminal (also called "command prompt" or "command line") is a window where you control your computer by typing text instead of clicking buttons. On Windows: press `Win + R`, type `cmd`, press Enter. On Mac: press `Cmd + Space`, type `Terminal`, press Enter.

#### Step 1 — Install Node.js (if not already installed)

Node.js is the platform Codex CLI runs on. Download the LTS version from [nodejs.org](https://nodejs.org) and install it with all default settings.

To check if Node.js is already installed, open a terminal and type:

```
node --version
```

If you see a version number (like `v22.0.0`), Node.js is installed. If you see an error, install it first.

#### Step 2 — Install Codex CLI

In your terminal, type:

```
npm install -g @openai/codex
```

Wait for it to finish. This installs the Codex CLI tool globally on your computer.

#### Step 3 — Set your OpenAI API key

An API key is like a password that lets Codex CLI connect to OpenAI's AI. Get yours at [platform.openai.com/api-keys](https://platform.openai.com/api-keys) (you need an OpenAI account).

In your terminal (Windows):

```
set OPENAI_API_KEY=sk-your-key-goes-here
```

Replace `sk-your-key-goes-here` with your actual key. To make this permanent so you don't have to set it every time, add it to your system environment variables (search "environment variables" in Windows Settings).

#### Step 4 — Get this repository

A repository is just a project folder stored on GitHub. "Cloning" means downloading a copy to your computer.

If you have Git installed:

```
git clone https://github.com/sodam-ai/gptaku_plugins.git
cd gptaku_plugins
```

If you do not have Git, download the ZIP file from GitHub using the green "Code" button on the repository page, then unzip it.

#### Step 5 — Install GPTaku skills

From inside the `gptaku_plugins` folder in your terminal:

```
.\scripts\install-codex-skills.cmd
```

This automatically installs all `gptaku-` prefixed skills into your Codex CLI. You only need to do this once.

#### Step 6 — Test your setup

```
.\scripts\test-dual-setup.cmd
```

You should see a list of skill names. If you do, everything is working.

#### Step 7 — Start using a skill

Start Codex CLI and describe what you want, referencing the skill by name:

```
Use prd and interview me to plan a neighborhood app idea I have.
```

```
Use gptaku-deep-research-main and research the market for AI writing tools.
```

---

### Path B: ChatGPT — No Installation Required

**Best for:** Complete beginners, anyone who wants to start right now without any setup.

**What you need:** A free account at [chat.openai.com](https://chat.openai.com). GPT-4o access is included with ChatGPT Plus; free accounts can use GPT-4o mini.

#### Step 1 — Open ChatGPT

Go to [chat.openai.com](https://chat.openai.com) in your web browser and start a new conversation.

#### Step 2 — Activate GPTaku mode

At the start of a new conversation, paste this message:

```
I want to use GPTaku workflows. Please act as if you have these built-in skills:

- show-me-the-prd: Interview me first with one question at a time, then write a structured product plan
- deep-research: Research any topic with multi-source structured output
- git-teacher: Explain Git and GitHub in simple beginner-friendly language using the "cloud folder" analogy
- pumasi: Split any large task into smaller parallel subagent jobs
- kkirikkiri: Build an AI team structure from one natural-language goal
- docs-guide: Find and explain official documentation clearly and accurately
- vibe-sunsang: Mentor me on growing as a vibe coder
- skillers-suda: Help me design a new custom AI workflow through an interview
- nopal: Help me automate Google Workspace tasks using natural language

Always use plugins, skills, MCP tools, and subagents actively when they help.
Explain everything in simple language. Never assume I know technical terms.
Ask me questions before making decisions. Break everything into small steps.
```

#### Step 3 — Start working

Now just describe what you want in plain language:

```
I want to plan an app that helps dog owners find local dog-friendly parks.
Start the PRD interview with me.
```

**Tip for regular use:** Save the activation message above in a notes app (like Notepad, Apple Notes, or Notion) so you can paste it quickly at the start of any new ChatGPT session.

---

### Path C: Claude CLI

**Best for:** People already using Claude CLI (this tool), who want all GPTaku plugins available as skills.

#### Step 1 — Launch Claude with GPTaku loaded

From inside the `gptaku_plugins` folder in your terminal:

```
.\scripts\claude-with-gptaku.cmd
```

This starts Claude CLI with all GPTaku plugins pre-loaded. Do not open Claude CLI directly — always use this launcher script to get the plugins.

#### Step 2 — Use a plugin

Once Claude is running, invoke any plugin by skill name:

```
/show-me-the-prd
```

Or simply describe what you want and Claude will match you to the right plugin:

```
I want to create a product plan for my app idea. Where do I start?
```

---

## Complete Beginner's Guide

This section is for people who have never used a terminal, have never downloaded a code repository, and are not sure what any of that means. Follow these steps exactly.

### Understanding the terminal

The terminal (also called "command prompt," "shell," or "command line") is a text-based way to control your computer. It looks like a plain black or white window with a blinking cursor.

- **On Windows 10/11:** Press `Win + R` on your keyboard. A small box appears. Type `cmd` and press Enter.
- **On Mac:** Press `Cmd + Space`. A search bar appears. Type `Terminal` and press Enter.
- **On Linux:** Press `Ctrl + Alt + T`.

You will see something like `C:\Users\YourName>` (Windows) or `yourname@computer:~$` (Mac/Linux). This is your prompt — the place where you type commands.

**How to use the terminal:** Type a command exactly as written, then press Enter. The terminal runs the command and shows you the result. That is all.

### Understanding what "installing" means

When you type `npm install -g @openai/codex` in the terminal, you are asking your computer to download and set up the Codex CLI program. The computer connects to the internet, downloads the files, and sets everything up automatically. You do not need to click anything else.

### What if something goes wrong?

Read the error message carefully. Most errors explain what went wrong. Common fixes:

- "npm not found" → Install Node.js from [nodejs.org](https://nodejs.org) first
- "Access denied" → Run your terminal as Administrator (Windows: right-click Command Prompt, select "Run as administrator")
- "OPENAI_API_KEY not set" → You need to set your API key (see Step 3 of Path A)

If you are stuck, the [Troubleshooting](#troubleshooting) section at the bottom of this document has more specific fixes.

### I do not want to use the terminal at all

That is completely fine. Use **Path B** (ChatGPT). All plugins work in ChatGPT by pasting the activation message shown in Path B. No terminal, no installation, no technical knowledge needed.

---

## Copy-Paste Starter Prompts

Use these prompts immediately in ChatGPT, Codex CLI, or Claude CLI. Copy exactly as written and fill in the `[brackets]` with your specific content.

**Plan a product or app:**
```
I have an idea: [describe your idea in one or two sentences].
Please interview me about this idea one question at a time and help me create
a complete product plan. I have never built anything before.
```

**Research any topic:**
```
Please research [your topic] deeply.
I need multiple sources, key findings summarized, conflicting viewpoints noted,
and a clear conclusion. Use a multi-agent approach and verify claims across sources.
```

**Learn Git from zero:**
```
I have never used Git before. Please explain what it is using the cloud folder analogy,
then walk me through saving my first project to GitHub step by step.
Treat me as a complete beginner.
```

**Build software with natural language only:**
```
I want to build [describe what you want to build].
I only communicate in natural language — please handle all technical decisions.
Use parallel agents to build different parts simultaneously where possible.
```

**Create an AI team:**
```
I am working on [describe your project or goal].
Please build me an AI team with the right specialist roles for this project.
Assign responsibilities and explain how they will work together.
```

**Automate a Google Workspace task:**
```
I need to [describe your Google task — e.g., "send weekly summary emails to my team
from a Google Sheet" or "schedule meetings from a list in Google Drive"].
Please help me set this up step by step using natural language.
```

**Get AI mentor coaching:**
```
I am a vibe coder — I use AI for everything and communicate only in natural language.
Please mentor me. Start by understanding where I am now and what I want to get better at.
```

**Design a custom AI skill:**
```
I keep asking my AI to [describe the repeated task].
I want to turn this into a proper reusable skill.
Please interview me about the workflow and help me design it from scratch.
```

---

## All 9 Plugins — Complete Guide

---

### 1. show-me-the-prd

**What it does:** Transforms your rough idea into a complete, structured product requirements document (PRD) through a friendly interview.

**What is a PRD?** A Product Requirements Document is the detailed blueprint for any product or service. It describes: what the product is, who it is for, what problem it solves, what features it needs, how success will be measured, and what the timeline looks like. Professional product teams spend days or weeks writing these. GPTaku's `show-me-the-prd` does it in a conversation by asking you the right questions one at a time.

**When to use it:**
- You have an app, website, service, or business idea but do not know where to start
- You want to pitch your idea to developers, investors, or collaborators and need a written plan
- You need to clarify your own thinking before you start building
- You are starting a new project and want a clear map before taking action

**How it works:** The plugin turns your AI into an experienced product manager. It asks targeted questions one at a time about your target users, the problem being solved, key features, business model, competition, and success metrics. When the interview is complete, it synthesizes your answers into a structured professional PRD.

**Example prompts:**

```
Use prd and interview me to plan a mobile app for tracking daily water intake.
```

```
I want to build a browser extension that summarizes long articles automatically.
Use show-me-the-prd and guide me through a product planning interview.
```

```
I have a subscription box business idea for indie game merchandise.
Interview me and help me build a complete product plan.
```

**Skill commands:**
- Codex CLI / Claude CLI: `gptaku-show-me-the-prd`
- Short alias: `prd`

---

### 2. deep-research

**What it does:** Conducts thorough, multi-source research on any topic using multiple AI agents working simultaneously, then synthesizes findings into a verified, structured report.

**Why it is different from a regular AI answer:** A normal AI answer comes from a single pass through the model's training data. `deep-research` is different — it sends multiple specialized query agents to explore different angles of your topic at the same time (like having a research team of five instead of one researcher), then cross-references their findings to filter out weak or unsupported claims. The result is more thorough, more balanced, and more reliable.

**When to use it:**
- You need comprehensive information on a complex or multi-faceted topic
- You want to understand multiple perspectives, not just one angle
- You are writing an article, report, or making an important business decision
- You need to verify whether something is actually true or widely supported
- You want information that goes beyond what a quick AI chat would produce

**How it works:** Two coordinated skills handle the workflow. `gptaku-deep-research-main` acts as the research director — it plans the research strategy and defines the angles. `gptaku-deep-research-query` agents are the workers that gather information on each angle. Results are cross-referenced and assembled into a report with source diversity and confidence indicators.

**Example prompts:**

```
Use gptaku-deep-research-main and research the current state of open-source
large language models. I need: key players, capabilities, licensing, and future outlook.
```

```
Research the health effects of intermittent fasting using deep-research.
Include supporting evidence, criticisms, and what current scientific consensus is.
```

```
Use deep research to find the most effective marketing strategies for
B2C SaaS products. I need real examples, not generic advice.
```

**Skill commands:**
- Codex CLI / Claude CLI: `gptaku-deep-research-main`, `gptaku-deep-research-query`

---

### 3. pumasi

**What it does:** Orchestrates parallel software development using multiple Codex CLI subagents — letting you build complex software by describing what you want in plain language, with AI agents handling different parts simultaneously.

**What does "pumasi" mean?** Pumasi (품앗이) is a traditional Korean concept: community members helping each other with labor, sharing work so everyone benefits. In this plugin, your AI orchestrator creates a team of worker agents that share the coding work and build in parallel.

**When to use it:**
- You want to build software or a tool but do not know how to code
- Your project is large enough that building it sequentially would take too long
- You want to use natural language exclusively — no need to specify technical architecture
- You are a vibe coder who wants to get the most leverage from AI

**How it works:** You describe what you want to build. The orchestrator AI analyzes the project, breaks it into independent workstreams, and spins up multiple Codex CLI subagents — each building a separate piece. The orchestrator monitors progress, resolves integration issues, and assembles the final result.

**Example prompts:**

```
Use gptaku-pumasi to build a personal finance tracker web app.
It should track income and expenses, show monthly charts, and let me export to CSV.
I only speak natural language — handle all technical decisions.
```

```
Build a Chrome extension that detects clickbait headlines on news sites and highlights them.
Use pumasi to build the extension logic, frontend UI, and settings page in parallel.
```

```
Use pumasi to build a Python script that monitors a folder,
renames files by a rule I will describe, and logs all changes.
```

**Skill command:**
- Codex CLI / Claude CLI: `gptaku-pumasi`

---

### 4. kkirikkiri

**What it does:** Builds a complete AI team tailored to your specific project, with specialized roles, defined responsibilities, and coordination structure — all described in plain language.

**What does "kkirikkiri" mean?** Kkirikkiri (끼리끼리) means "birds of a feather" in Korean — people naturally working together because they belong together. This plugin assembles the right collection of AI specialists for your specific project, each one playing a distinct role.

**When to use it:**
- Your project needs multiple types of expertise simultaneously (writing, research, design, development)
- You want a consistent AI team that works across multiple sessions
- You are managing a complex, ongoing project that benefits from specialist roles
- You want each AI conversation partner to stay in their lane and do their job well

**How it works:** You describe your project and goals. The plugin interviews you to understand what expertise you need. It defines team roles, creates specialized prompts for each role, and establishes communication protocols between team members so work flows smoothly.

**Example prompts:**

```
Use gptaku-kkirikkiri to build me a team for launching an online course about AI for beginners.
I need help with: curriculum design, content writing, technical review, and marketing.
```

```
I run a YouTube channel about personal finance. Use kkirikkiri to create
an AI team for: research, scriptwriting, thumbnail concepts, and audience strategy.
```

```
I am starting a newsletter about sustainable technology.
Build me a team for trend research, article drafting, fact-checking, and promotion.
```

**Skill command:**
- Codex CLI / Claude CLI: `gptaku-kkirikkiri`

---

### 5. git-teacher

**What it does:** Teaches Git and GitHub to complete beginners using the "cloud folder" analogy — making version control (the system developers use to save and track changes in their work) understandable to anyone.

**What is Git?** Git is the system that virtually all developers use to save versions of their work and collaborate with others. It is notoriously confusing for beginners because it uses unfamiliar technical language. `git-teacher` translates everything into everyday concepts:

- A repository = a cloud folder for your project
- Committing = saving a snapshot of your work with a note
- Branches = draft folders where you experiment without affecting the main version
- Pushing = uploading your saved work to the internet (GitHub)
- Pulling = downloading the latest version from the internet

**When to use it:**
- You have never used Git before and want to start
- You hear about Git and GitHub but have no idea what they are or why you need them
- You want to save and back up your AI-generated projects properly
- You want to share your work on GitHub without knowing the technical steps
- Something went wrong in Git and you need plain-language help fixing it

**Sub-skills and what each one does:**

| Sub-skill | When to use it |
|-----------|---------------|
| `gptaku-git-teacher-help` | General Git questions — explain any concept in plain language |
| `gptaku-git-teacher-setup` | Setting up Git on your computer for the very first time |
| `gptaku-git-teacher-save` | Saving (committing) your work — step-by-step walkthrough |
| `gptaku-git-teacher-review` | Reviewing your changes before you save them |
| `gptaku-git-teacher-status` | Checking the current state of your project |
| `gptaku-git-teacher-upload` | Uploading (pushing) your saved work to GitHub |

**Example prompts:**

```
Use gptaku-git-teacher-help and explain what Git is.
I have genuinely never heard of it before.
```

```
Use gptaku-git-teacher-setup to walk me through installing and setting up
Git on my Windows computer for the first time. Assume I know nothing.
```

```
I just finished a project and want to save it to GitHub for the first time.
Use gptaku-git-teacher-upload and walk me through every single step.
```

**Skill commands:**
- Codex CLI / Claude CLI: `gptaku-git-teacher-help`, `gptaku-git-teacher-save`, `gptaku-git-teacher-setup`, `gptaku-git-teacher-review`, `gptaku-git-teacher-upload`, `gptaku-git-teacher-status`

---

### 6. docs-guide

**What it does:** Finds, reads, and explains official documentation for any software, library, or tool — giving you accurate, up-to-date answers by fetching actual documentation through MCP instead of relying on potentially outdated AI memory.

**Why this matters:** When you ask an AI how to use a specific tool, the AI might give you information from its training data — which could be months or years out of date. Software updates constantly. `docs-guide` connects via MCP to fetch the real, current official documentation and then explains it in plain language at your level.

**When to use it:**
- You want to know how to use a specific feature of any software or library
- You keep getting conflicting information from different AI answers
- You need the authoritative, accurate answer rather than a best guess
- A tool was recently updated and you need current information
- You are learning something new and want accurate beginner-friendly explanations

**How it works:** The plugin connects via MCP (Model Context Protocol) to documentation sources. It identifies the relevant sections for your question, filters out overwhelming technical detail, and presents exactly what you need with plain-language explanations and working examples.

**Example prompts:**

```
Use gptaku-docs-guide-knowledge to explain how authentication works in Next.js 14.
I am a beginner — show me the official way and explain each step.
```

```
What are the current rate limits for the OpenAI API?
Use docs-guide to get the official current numbers.
```

```
I want to use Supabase for my first database.
Use docs-guide to walk me through the official getting started guide
and explain what each step actually does.
```

**Skill command:**
- Codex CLI / Claude CLI: `gptaku-docs-guide-knowledge`

---

### 7. vibe-sunsang

**What it does:** Provides personalized AI mentoring and growth coaching designed specifically for vibe coders — people who build with AI using only natural language, without writing traditional code.

**What does "sunsang" mean?** Sunsang (선생님) means "teacher" in Korean. This plugin acts as your dedicated AI teacher who understands how vibe coding works, tracks your growth over time, gives honest and encouraging feedback, and helps you develop into a more capable, confident AI-powered creator.

**When to use it:**
- You are new to vibe coding and want personal guidance on where to start
- You feel stuck or overwhelmed and need a mentor to give you direction
- You want someone to track and reflect on your progress with you
- You want honest feedback on how effectively you are working with AI
- You are ready to level up and want a structured growth plan
- You just finished a project and want to extract lessons from it

**Sub-skills and what each one does:**

| Sub-skill | When to use it |
|-----------|---------------|
| `gptaku-vibe-sunsang-onboard` | First time — introduces you to vibe coding, assesses your starting point |
| `gptaku-vibe-sunsang-mentor` | Live mentoring — ask anything, get personalized guidance |
| `gptaku-vibe-sunsang-growth` | Growth review — identify your strengths and what to work on next |
| `gptaku-vibe-sunsang-knowledge` | Deepen your understanding of AI tools and concepts |
| `gptaku-vibe-sunsang-retro` | Retrospective — reflect on completed work and extract lessons learned |

**Example prompts:**

```
Use gptaku-vibe-sunsang-onboard to introduce me to vibe coding.
I have used ChatGPT casually but never tried to build anything with AI.
```

```
Use gptaku-vibe-sunsang-mentor. I keep writing vague prompts and getting vague results.
Help me write better prompts. Give me exercises I can try today.
```

```
I just finished building my first web app using AI.
Use gptaku-vibe-sunsang-retro to help me reflect on what went well and what I should
do differently next time.
```

**Skill commands:**
- Codex CLI / Claude CLI: `gptaku-vibe-sunsang-mentor`, `gptaku-vibe-sunsang-growth`, `gptaku-vibe-sunsang-knowledge`, `gptaku-vibe-sunsang-onboard`, `gptaku-vibe-sunsang-retro`

---

### 8. skillers-suda

**What it does:** Helps you design and build your own custom AI workflow (skill) through a structured, friendly interview — turning a repeated task or workflow pattern you already use into a proper, reusable skill.

**What does "suda" mean?** Suda (수다) means "chatting" or "having a conversation" in Korean. This plugin is about having a productive conversation that results in a new, reusable AI skill built exactly to your needs.

**When to use it:**
- You keep asking your AI to do the same type of task and want to make it a one-command shortcut
- You have a unique workflow that none of the existing plugins cover
- You want to share a useful prompt pattern you have discovered with others
- You want to level up from just using AI to designing AI workflows
- You want to contribute a new skill back to the GPTaku project

**How it works:** The plugin interviews you about the workflow you want to automate. It asks about: what triggers the workflow, what information it needs from you, what steps it follows, what the output looks like, and edge cases to handle. It then drafts a proper skill definition you can use immediately or share.

**Example prompts:**

```
Use gptaku-skillers-suda to help me design a skill for writing weekly project updates.
I have a specific format I like but always forget to follow it consistently.
```

```
Every time I start a new project I go through the same mental checklist.
Use skillers-suda to interview me and turn this into a proper reusable AI skill.
```

```
I want a skill for reviewing writing specifically for clarity and jargon.
Use gptaku-skillers-suda to design it with me from scratch.
```

**Skill command:**
- Codex CLI / Claude CLI: `gptaku-skillers-suda`

---

### 9. nopal

**What it does:** Automates your Google Workspace — Gmail, Google Calendar, Google Drive, Google Sheets, and more — using plain natural language. No formulas, no App Scripts, no technical knowledge required.

**What does "nopal" mean?** Nopal (노팔) is a playful name bridging natural language to platform actions. The plugin closes the gap between what you want to do and the complexity of Google's tools — you describe what you need, and nopal handles the technical implementation.

**When to use it:**
- You want to automate repetitive Gmail tasks (auto-labeling, sending follow-ups, organizing)
- You need calendar management that goes beyond manually clicking through settings
- You want Google Drive files organized automatically based on rules you describe
- You need Google Sheets updated based on conditions or events you specify
- You want to connect multiple Google services together (e.g., "when a form is submitted, add to calendar and send a Gmail confirmation")

**Sub-skills and what each one does:**

| Sub-skill | When to use it |
|-----------|---------------|
| `gptaku-nopal-setup` | First time — connects your Google account and configures permissions |
| `gptaku-nopal-orchestrate` | Ongoing use — takes natural language instructions and executes the automation |

**Important:** Always run `gptaku-nopal-setup` before using `gptaku-nopal-orchestrate` for the first time. The setup step authorizes the connection to your Google account.

**Example prompts:**

```
Use gptaku-nopal-setup to connect my Google account and get ready for automation.
```

```
Use gptaku-nopal-orchestrate: Every Friday at 4pm, send a summary email to my team
with this week's completed tasks from our shared Google Sheet called "Team Tasks 2026."
```

```
Automatically label all emails from addresses ending in @client-domain.com
as "Client" and move them to a Gmail folder called "Clients."
```

```
Create a Google Calendar event for every row in my Google Sheet where column B
says "Confirmed" — use the date in column C and the description in column A.
```

```
When I receive an email with "Invoice" in the subject line, save any PDF attachments
to a Google Drive folder called "Invoices 2026" and add a row to my expense tracker sheet.
```

**Skill commands:**
- Codex CLI / Claude CLI: `gptaku-nopal-setup`, `gptaku-nopal-orchestrate`

---

## Codex Skills Reference

Complete list of all `gptaku-` prefixed skills installed by `scripts/install-codex-skills.cmd`.

| Skill Name | Plugin | What it does |
|-----------|--------|-------------|
| `gptaku-show-me-the-prd` | show-me-the-prd | Start a PRD planning interview |
| `prd` | show-me-the-prd | Short alias — same as above |
| `gptaku-deep-research-main` | deep-research | Launch a full multi-agent deep research session |
| `gptaku-deep-research-query` | deep-research | Run a focused single research query |
| `gptaku-pumasi` | pumasi | Start parallel coding orchestration with subagents |
| `gptaku-kkirikkiri` | kkirikkiri | Build a natural language AI team |
| `gptaku-git-teacher-help` | git-teacher | Get general Git help in plain language |
| `gptaku-git-teacher-setup` | git-teacher | First-time Git installation and setup guide |
| `gptaku-git-teacher-save` | git-teacher | Step-by-step walkthrough for saving (committing) work |
| `gptaku-git-teacher-review` | git-teacher | Review your changes before saving |
| `gptaku-git-teacher-status` | git-teacher | Check the current state of your project |
| `gptaku-git-teacher-upload` | git-teacher | Upload (push) your work to GitHub |
| `gptaku-docs-guide-knowledge` | docs-guide | Fetch and explain official docs via MCP |
| `gptaku-vibe-sunsang-onboard` | vibe-sunsang | First-time vibe coder onboarding |
| `gptaku-vibe-sunsang-mentor` | vibe-sunsang | Live personalized AI mentoring session |
| `gptaku-vibe-sunsang-growth` | vibe-sunsang | Growth review and gap analysis |
| `gptaku-vibe-sunsang-knowledge` | vibe-sunsang | Deepen understanding of AI tools and concepts |
| `gptaku-vibe-sunsang-retro` | vibe-sunsang | Retrospective on completed work |
| `gptaku-skillers-suda` | skillers-suda | Design a new custom AI skill through interview |
| `gptaku-nopal-setup` | nopal | First-time Google Workspace connection setup |
| `gptaku-nopal-orchestrate` | nopal | Execute Google Workspace automation tasks |

**How to use a skill in Codex CLI:**

Reference the skill by name in natural language:

```
Use prd and interview me for my app idea.
```

```
Use gptaku-deep-research-main and research remote work productivity trends.
```

**How to use a skill in Claude CLI:**

Type the skill name as a slash command:

```
/gptaku-show-me-the-prd
```

Or describe what you want and Claude will suggest the right skill automatically.

---

## Recommended Learning Path

If you are brand new to GPTaku Plugins and AI tools, follow this progression. Each step builds naturally on the previous one.

### Week 1 — Orientation

| Day | Action | Why |
|-----|--------|-----|
| Day 1 | Run `gptaku-vibe-sunsang-onboard` | Understand where you are starting from |
| Day 2 | Run `gptaku-git-teacher-setup` | Set up Git so you can save your work properly |
| Day 3-4 | Try `show-me-the-prd` with a small idea | Experience the interview process with low stakes |
| Day 5-7 | Return to `vibe-sunsang-mentor` | Share early impressions and get direction |

### Week 2 — Building foundations

| Day | Action | Why |
|-----|--------|-----|
| Day 8-9 | Use `deep-research` on a topic you are curious about | Experience multi-agent research depth |
| Day 10-11 | Use `docs-guide` with a tool you want to learn | See how MCP delivers accurate answers |
| Day 12-14 | Use `vibe-sunsang-growth` to review your progress | Identify strengths and what to focus on |

### Week 3 — Creating

| Day | Action | Why |
|-----|--------|-----|
| Day 15-17 | Try `pumasi` to build something small | Experience parallel agent building firsthand |
| Day 18-20 | Use `kkirikkiri` for a real project you have in mind | See what a coordinated AI team feels like |
| Day 21 | Do your first `vibe-sunsang-retro` | Extract lessons from your first three weeks |

### Week 4 — Mastery

| Day | Action | Why |
|-----|--------|-----|
| Day 22-24 | Design your first custom skill with `skillers-suda` | Move from user to creator |
| Day 25-27 | Set up and use `nopal` for a real Google task | See automation working in your actual tools |
| Day 28 | Run `vibe-sunsang-growth` again | Measure how far you have come and plan forward |

**You know you are ready to call yourself an intermediate vibe coder when:**
- You reach for the right plugin instinctively without looking it up
- Your prompts produce good results on the first or second try most of the time
- You have designed at least one custom skill of your own
- You are using Git regularly to save and track your work
- You have run at least one `vibe-sunsang-retro` and acted on what you learned

---

## Troubleshooting

### The install script ran but I do not see any gptaku- skills

Run `.\scripts\test-dual-setup.cmd` to diagnose. Make sure you are running the script from inside the `gptaku_plugins` folder. If you see "repo not found," set the `GPTAKU_REPO_ROOT` environment variable to the full path of this folder, or move the folder to the default path shown in the error.

### Codex CLI says "command not found" or "codex is not recognized"

Codex CLI is not installed or not in your system PATH. Run `npm install -g @openai/codex` again in a fresh terminal. If you see "npm not found," install Node.js from [nodejs.org](https://nodejs.org) first, then try again.

### I get an error about an API key

Your OpenAI API key is missing or incorrect. Make sure you set `OPENAI_API_KEY` in your terminal session. Keys start with `sk-`. Get a new one at [platform.openai.com/api-keys](https://platform.openai.com/api-keys). To make the key permanent across sessions, add it to your system environment variables.

### The `prd` skill starts writing immediately without interviewing me first

The skill needs to be reinstalled. Run:

```
.\scripts\install-codex-skills.cmd
.\scripts\test-dual-setup.cmd
```

Then completely close and restart Codex CLI. The interview-first behavior should be enforced after reinstall.

### Claude CLI does not have GPTaku skills loaded

Always launch Claude using the GPTaku launcher script instead of opening Claude directly:

```
.\scripts\claude-with-gptaku.cmd
```

Opening Claude CLI directly will not load the GPTaku plugins.

### The `nopal` plugin cannot connect to my Google account

You must run `gptaku-nopal-setup` before using `gptaku-nopal-orchestrate`. This is a one-time authorization step. You will see a Google sign-in popup — allow it and grant the requested permissions.

### `docs-guide` is not fetching live documentation

MCP connections require your AI tool to have MCP support configured. This works natively in Claude CLI and in Codex CLI. In plain ChatGPT without a configured MCP server, `docs-guide` will fall back to training data. For live documentation access, use Codex CLI or Claude CLI.

### `deep-research` is taking a long time

This is expected behavior. Multiple agents are working in parallel and the orchestrator is cross-referencing results. Complex topics may take several minutes. If you need a quick answer, use a regular AI chat instead. `deep-research` is for when you need depth and reliability over speed.

### I accidentally deleted something and Git did not catch it

Run `gptaku-git-teacher-help` and describe exactly what happened and when. Git keeps a detailed history of all saved changes — recovery is usually possible, but the exact steps depend on your situation. Be honest about what commands you ran.

### Non-English characters look garbled in the Windows terminal

This is a Windows terminal encoding display issue, not file corruption. Your files are saved correctly with proper encoding. You can continue working normally. To fix the display: in Command Prompt, type `chcp 65001` and press Enter before running scripts.

### Permission prompts appear when running the install script

This is normal on Windows. Codex CLI needs permission to write to your global skills folder. Click "Allow" or "Yes" to continue. If you are not comfortable allowing it, inspect the script first at `scripts/install-codex-skills.cmd` — all it does is copy skill files to your Codex configuration directory.

### I am using ChatGPT (Path B) and the AI does not seem to be following plugin behavior

In ChatGPT, always start a brand new conversation when switching plugins or activating GPTaku mode. Paste the activation message (from Path B) at the very start of the conversation, before saying anything else. Old conversations carry context that may override plugin behavior.

---

## Security Notes

### API keys

- Never share your OpenAI API key (`sk-...`) or Anthropic API key with anyone
- Never paste your API key into a public chat, GitHub repository, social media post, or forum
- API keys are like passwords — treat them with the same care
- If you accidentally expose a key, immediately revoke it at the provider's dashboard and generate a new one:
  - OpenAI: [platform.openai.com/api-keys](https://platform.openai.com/api-keys)
  - Anthropic: [console.anthropic.com/settings/keys](https://console.anthropic.com/settings/keys)

### Google Workspace (nopal plugin)

- The `nopal` plugin requires you to authorize access to your Google account during setup
- Only grant the minimum permissions needed for your specific use case
- Read carefully what access you are granting before clicking "Authorize"
- You can review and revoke access at any time via [myaccount.google.com/permissions](https://myaccount.google.com/permissions)
- Revoking access does not delete your data — it only removes nopal's ability to act on your account

### Your conversation data

- What you type in AI sessions may be processed by OpenAI or Anthropic according to their privacy policies
- Do not paste sensitive personal data, confidential business information, passwords, or financial details into AI prompts unless you have reviewed the relevant privacy policy
- Review OpenAI's data policy at [openai.com/policies/privacy-policy](https://openai.com/policies/privacy-policy)
- Review Anthropic's data policy at [anthropic.com/privacy](https://anthropic.com/privacy)

### This repository

- GPTaku Plugins is open source — anyone can read the code and skill files
- Do not add files containing API keys, passwords, `.env` files, or personal configuration to this folder
- The `.gitignore` file is configured to prevent common sensitive file types from being accidentally uploaded to GitHub
- If you maintain this fork: always review all changed files before pushing to GitHub

---

## File Reference

```
gptaku_plugins/
│
├── plugins/                              All 9 plugin definitions
│   ├── show-me-the-prd/                  PRD interview + planning plugin
│   │   ├── README.md
│   │   ├── CHANGELOG.md
│   │   ├── THREAD.md
│   │   ├── commands/
│   │   └── skills/
│   ├── deep-research/                    Multi-agent research plugin
│   ├── pumasi/                           Parallel coding orchestration plugin
│   ├── kkirikkiri/                       AI team builder plugin
│   ├── git-teacher/                      Git for beginners plugin
│   ├── docs-guide/                       Official documentation via MCP plugin
│   ├── vibe-sunsang/                     AI mentor for vibe coders plugin
│   ├── skillers-suda/                    Custom skill designer plugin
│   └── nopal/                            Google Workspace automation plugin
│
├── codex/                                Codex CLI integration layer
│   ├── SKILLS_INDEX.md                   Maps all Codex skills to source plugins
│   └── skills/                           Generated Codex skill files
│       ├── gptaku-show-me-the-prd
│       ├── gptaku-deep-research-main
│       ├── gptaku-deep-research-query
│       ├── gptaku-pumasi
│       ├── gptaku-kkirikkiri
│       ├── gptaku-git-teacher-help
│       ├── gptaku-git-teacher-save
│       ├── gptaku-git-teacher-setup
│       ├── gptaku-git-teacher-review
│       ├── gptaku-git-teacher-status
│       ├── gptaku-git-teacher-upload
│       ├── gptaku-docs-guide-knowledge
│       ├── gptaku-vibe-sunsang-mentor
│       ├── gptaku-vibe-sunsang-growth
│       ├── gptaku-vibe-sunsang-knowledge
│       ├── gptaku-vibe-sunsang-onboard
│       ├── gptaku-vibe-sunsang-retro
│       ├── gptaku-skillers-suda
│       ├── gptaku-nopal-orchestrate
│       ├── gptaku-nopal-setup
│       └── prd                           Short alias for show-me-the-prd
│
├── scripts/                              Setup and launcher scripts
│   ├── install-codex-skills.cmd          Install all gptaku- skills into Codex CLI
│   ├── install-codex-skills.ps1          PowerShell version of the install script
│   ├── test-dual-setup.cmd               Verify your Codex + Claude setup
│   ├── test-dual-setup.ps1               PowerShell version of the test script
│   ├── claude-with-gptaku.cmd            Launch Claude CLI with all plugins loaded
│   └── build-codex-skills.ps1            Rebuild skills from plugin source (maintainers)
│
├── docs/                                 Additional documentation
│   └── CODEX_AND_CLAUDE_CLI.md           Technical notes for both CLI tools
│
├── README.md                             This file (English)
├── README.ko.md                          Korean version
├── README.ja.md                          Japanese version
├── README.zh-CN.md                       Simplified Chinese version
├── RELEASE_NOTES.md                      Release history and changelog
└── LICENSE                               SoDam AI Studio license
```

---

## License

**SoDam AI Studio**

Copyright (c) 2026 SoDam AI Studio (sodam-ai)

The GPTaku Plugins root integration layer, Codex skill adapter layer, launcher scripts, and all documentation files in this repository are provided under the SoDam AI Studio license.

You are free to:
- Use these plugins and skills for personal and commercial projects
- Modify and adapt the plugin prompts and skill definitions for your own needs
- Share derivative works with proper attribution

You must:
- Retain this license notice and attribution to SoDam AI Studio in any derivative work
- Clearly indicate if you have made modifications to the original
- Not represent derivative works as the unmodified original GPTaku Plugins

**Note on upstream plugin folders:** Some bundled upstream plugin directories may carry their own license notices inside their subdirectories. Those notices take precedence within their respective directories.

See the [LICENSE](./LICENSE) file for the complete license text.

---

## Upstream Credit

GPTaku Plugins (sodam-ai/gptaku_plugins) is a GPT-first fork of the original **fivetaku/gptaku_plugins** project.

The original project by [fivetaku](https://github.com/fivetaku) established the foundational plugin architecture, skill naming conventions, and core workflow paradigms that this fork builds upon. Without that original work, this project would not exist.

**Original repository:** [github.com/fivetaku/gptaku_plugins](https://github.com/fivetaku/gptaku_plugins)

**What this fork contributed on top of the original:**
- ChatGPT (GPT-4o) as the primary supported path with no-install instructions
- Full Codex CLI skill layer with `gptaku-` naming convention
- Claude CLI as a supported secondary path with a launcher script
- `scripts/install-codex-skills.cmd` — one-command skill installation
- `scripts/test-dual-setup.cmd` — setup verification script
- `scripts/claude-with-gptaku.cmd` — Claude CLI launcher with plugins
- `codex/SKILLS_INDEX.md` — complete skill-to-plugin mapping
- This README and full multilingual documentation (Korean, Japanese, Simplified Chinese)
- Beginner-first documentation rewritten from the ground up

Thank you to the original fivetaku team for building the GPTaku plugin ecosystem that made this GPT-first adaptation possible.

---

*GPTaku Plugins is maintained by [SoDam AI Studio](https://github.com/sodam-ai).*
*Built for vibe coders, complete beginners, and everyone who believes AI should be accessible to all.*

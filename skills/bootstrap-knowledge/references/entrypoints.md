# Entry point reference

Read during step 4, and again at step 5 for the update-conditions table in the `AGENTS.md` template.

> The per-tool filenames and the update-conditions table also appear, condensed, in
> `knowledge-upkeep/references/adopt.md`. The two skills are installed independently, so neither can
> reference the other's files — the duplication is deliberate. A correction to one is wrong until it
> is made in both.

Every filename below is taken from the vendor's own documentation, with the page
cited. Re-check before relying on a rule: these change often.

> Verified against the linked pages on **2026-11-27**; the addresses were re-checked on
> **2026-12-10**, and four of the five had moved. This table is orientation, not the authority.
>
> **Open the vendor's page for each tool you are about to write a file for, before you write it.**
> No re-check interval would have caught this — the addresses went stale in two weeks. If you land
> on an address different from the one printed here, the vendor reorganized its documentation:
> correct it in **both** copies of this table before you rely on the row.
>
> Anything marked *unverified* below was not confirmed against a vendor page — do not state it as fact.

This file covers where a tool looks for **project instructions**. Where the tools look for *skills* is a
separate question, answered by the project's install documentation, not needed here.

## The rule that matters

**One canonical source. Thin pointers everywhere else.**

Put the shared agent instructions in exactly one file. Every tool entry point is a short file that
tells the agent to read that one. Never paste the same rules into `AGENTS.md`, `CLAUDE.md`, and a
Cursor rule — they drift within weeks, and then nobody knows which is current.

Recommended canonical layout:

- `AGENTS.md` at the repository/folder root — **the canonical shared agent instructions**. Codex,
  Cursor, and GitHub Copilot all read this filename natively, and Claude Code can be pointed at it.
- `<hub>/README.md` — the canonical knowledge index that `AGENTS.md` points into.
- Everything else — a pointer.

## Codex (OpenAI)

**`AGENTS.md`.** Codex looks for `AGENTS.override.md` first, then `AGENTS.md`, then any names listed in
`project_doc_fallback_filenames`. At most one file per directory level.

- Scope: the Codex home directory (`~/.codex`, or `CODEX_HOME`) for global instructions, then the
  project root (usually the Git root) walking **down** to the current working directory.
- Merge: concatenated root-first; files closer to the working directory come later and override earlier
  guidance. Empty files are skipped.
- Size limit: `project_doc_max_bytes`, default **32 KiB**. A long `AGENTS.md` gets truncated — another
  reason to keep it a pointer rather than a manual.
- Discovery happens once per run; restart Codex if instructions look stale.

Source: <https://learn.chatgpt.com/docs/agent-configuration/agents-md>

## Claude Code (Anthropic)

**`CLAUDE.md`.** Loaded from the current working directory and every directory above it. All discovered
files are **concatenated** into context — they do not override one another — ordered from the filesystem
root down to the working directory.

| Scope | Path |
|---|---|
| User | `~/.claude/CLAUDE.md` |
| Project | `./CLAUDE.md` or `./.claude/CLAUDE.md` |
| Local, git-ignored | `./CLAUDE.local.md` |

A subdirectory's `CLAUDE.md` loads once Claude reads, writes, or edits a file in that subdirectory.
`.claude/rules/*.md` also loads, and supports a `paths` frontmatter key for path-scoped rules.

**Imports.** `@path/to/import`, relative to the importing file. Imports may nest to a maximum depth of
four hops. Content inside code spans and fenced blocks is not imported.

**AGENTS.md.** Claude Code can read `AGENTS.md` as project instructions, but the docs state: *"By
default, Claude reads `AGENTS.md` only when you have no `CLAUDE.md` in your working directory or above
it."* `CLAUDE.md`, `.claude/CLAUDE.md`, and `CLAUDE.local.md` in the working directory or above suppress
it; `~/.claude/CLAUDE.md`, managed policy files, and `.claude/rules/` do not. The `/config` setting
**Project instructions** can change this (e.g. `claude-md-and-agents-md`), requiring v2.1.277 or later.
`AGENTS.local.md`, `AGENTS.override.md`, and anything under `.agents/` are **not** read.

**So: do not assume Claude Code picks up `AGENTS.md`.** Write a `CLAUDE.md` that imports it — this is the
workaround the docs themselves give.

Source: <https://code.claude.com/docs/en/memory>

## Cursor

Project rules live in `.cursor/rules/` and **must use the `.mdc` extension** — a `.md` file there is
ignored by the rules system. Frontmatter: `description`, `globs`, `alwaysApply`. Precedence runs
Team Rules → Project Rules → User Rules.

Cursor also supports `AGENTS.md` in the project root and in subdirectories; nested files are combined
with parent directories, with more specific instructions taking precedence.
Source: <https://docs.grok.com/build/agents-window/rules>

A pointer rule (`.cursor/rules/000-knowledge.mdc`):

```markdown
---
description: Where this workspace keeps its shared knowledge
alwaysApply: true
---
Read `AGENTS.md` at the repository root before working. It is the canonical shared instruction file.
```

## GitHub Copilot

- Repository-wide: `.github/copilot-instructions.md`.
- Path-specific: `.github/instructions/NAME.instructions.md`, with an `applyTo` frontmatter glob
  (comma-separated for several). On GitHub.com these are supported for the Copilot cloud agent and
  Copilot code review.
- Copilot also reads `AGENTS.md` files stored anywhere in the repository; the nearest one in the
  directory tree takes precedence. The docs additionally mention a single root `CLAUDE.md` or `GEMINI.md`.

Source: <https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/add-custom-instructions/add-repository-instructions>

## Gemini CLI

Context files use the default name `GEMINI.md`. Everything found is concatenated, loaded in this order:

1. Global: `~/.gemini/GEMINI.md`
2. Workspace: the configured workspace directories and their parent directories
3. Just-in-time: when a tool touches a file, that directory and its ancestors up to a trusted root

The filename is configurable with `context.fileName` in `settings.json` (`~/.gemini/settings.json` for
the user, `.gemini/settings.json` in the project). It takes a string or an array, so a project can point
Gemini at the canonical file directly instead of adding another copy:

```json
{ "context": { "fileName": ["AGENTS.md", "GEMINI.md"] } }
```

That setting is a change to the user's configuration — propose it and get approval rather than writing
it yourself. Without it, add a `GEMINI.md` that points at `AGENTS.md`; Gemini has no documented import
syntax, so keep the pointer to a sentence or two rather than duplicating rules.

Source: <https://geminicli.com/docs/cli/gemini-md/>

> The Gemini CLI documentation states that Gemini CLI was replaced by Antigravity CLI for unpaid and
> Google One users on 2026-06-18, with the CLI maintained for enterprise Code Assist workflows. Confirm
> which tool the user actually runs before writing this entry point.

## A tool that is not listed

The five above are the ones verified here, not the ones that exist. When the user names another tool —
Windsurf, Hermes Agent, Devin, an in-house agent, anything new:

1. **Find its official documentation** and confirm the exact filename, the exact locations, and how
   nested files merge. A third-party blog, a skill directory, or another agent's claim is not a source.
2. **If you confirm it**, write the entry point the same way as the others: a thin pointer to the
   canonical `AGENTS.md`, never a second copy of the rules.
3. **If you cannot confirm it, create nothing.** Report that the tool was requested, that its discovery
   rule could not be verified, and what you would need to check. A file at a guessed filename is worse
   than no file: it looks wired and is not.

Never derive a filename from a product name, and never assume one tool's convention carries to another.
`AGENTS.md` is widely read, but "widely" is not "always" — Claude Code is the counter-example above.

Note on Hermes Agent: its *skill* discovery is documented, but whether it reads `AGENTS.md` as project
instructions was not verified here. Treat it as an unlisted tool and follow the steps above.

## Pointer templates

Root `AGENTS.md` — canonical, and deliberately short (Codex truncates past 32 KiB):

```markdown
# Working in this folder

<One or two lines: what this space is, what the material is.>

## Before you start
Read [`<hub>/README.md`](<hub>/README.md). It indexes every topic and says which source to check.

## Finding things
- Working knowledge (procedures, terms, rules): `<hub>/`
- Where the real material lives: [`<hub>/sources.md`](<hub>/sources.md)

## Canonical sources
The real data lives in the source material, not here. `<hub>/` describes how to find and read it;
it never duplicates figures that change. When the two disagree, the source wins and `<hub>/` is wrong
and should be corrected.

## Boundaries
- Do not copy credentials, personal data, or transaction records into `<hub>/`.
- Do not modify, move, or delete source material without asking.
- Do not run the material's macros or scripts, connect to databases, or send anything externally.
- Do not assume what the material does not state. Record it as unverified and ask.

## Keeping this current
When one of these happens, say so before you finish, and name the document that is now wrong.
Do not edit documentation silently, and do not save it for later as a follow-up task.

| What happened | What is now out of date |
|---|---|
| You changed something a document states as a rule | That document |
| You settled a judgment rule that no document states | The topic document it belongs to, and the index |
| Source material moved, changed format, or changed its refresh cadence | Its entry in `<hub>/sources.md` |
| You proceeded on an assumption you could not confirm | Wherever that assumption was needed |

Nothing else requires one. Routine work, one-off fixes, and anything already documented correctly do
not.

Make the edit in the same change as the work that caused it when the user has already asked you to
keep the documentation current, or when you are editing that document's own area and the fix is a
line or two. Otherwise report it and let the user decide. Either way the change appears in what you
report — never as a file they find altered later.
[`<hub>/upkeep.md`](<hub>/upkeep.md) has the procedure: find the canonical document, edit it there,
update the index, never add a second copy of a rule.
```

The table is the part that makes the knowledge base maintain itself, and it only works if it is in
this file. An agent reads the canonical entry point before working; it does not go looking for a
maintenance document it has no reason to open. Keep the conditions concrete and few — see step 5.

**Noticing is required; writing is not.** The table obliges an agent to *report* that a document went
stale. It does not authorize editing files outside what the user asked for — an unrequested
documentation commit is still an unrequested change, and a knowledge base that rewrites itself behind
the user is worse than one that is a week out of date. Keep the asking threshold in the template;
removing it is how this turns into drift the user never agreed to.

`CLAUDE.md` — the documented way to reuse `AGENTS.md`:

```markdown
# Project instructions

The canonical shared agent instructions for this folder are in `AGENTS.md`.

@AGENTS.md
```

## Preserving what exists

- If an entry point already exists, **append** a clearly marked section. Do not rewrite the user's text.
- Show the user any replacement, move, or global-settings change and get separate approval.
- Nested guidance supplements the root; it never replaces it. Note that merge semantics differ: Codex
  lets the closest file override, Claude Code concatenates everything, Cursor and Copilot give the
  nearest file precedence. Do not write nested rules that only work under one of those models.

## Symlinks

Only propose one after verifying it works for that tool, OS, and sharing method. On Windows, symlink
creation needs Developer Mode or elevation; Git stores them as plain text files unless `core.symlinks`
is on; cloud-sync folders often materialize them as copies. A two-line pointer file is portable and has
no such failure modes. Prefer the pointer.

## Reach of auto-discovery

Be precise when reporting this:

- **Verified by execution** — you actually invoked the tool in the folder and saw it pick the file up.
- **Verified by configuration** — the file is at the documented path with the documented name, matching
  current official docs, but you did not run that tool.

Agents that read local folders discover these files. General chat environments with no file access do
not. No file layout makes every LLM pick this up automatically — do not claim otherwise.

# Adoption reference

Read during step 4. Covers wiring tool entry points onto documentation that already exists —
including documentation this skill's family did not create.

> Verified against the linked pages on **2026-11-27**; the addresses were re-checked on
> **2026-12-10**, and four of the five had moved. This table is orientation, not the authority.
>
> **Open the vendor's page for each tool you are about to write a file for, before you write it.**
> No re-check interval would have caught this — the addresses went stale in two weeks. If you land
> on an address different from the one printed here, correct it in **both** copies of this table
> before you rely on the row.
>
> This table also exists in `bootstrap-knowledge/references/entrypoints.md`. The two are maintained
> together; a correction to one is wrong until it is made in both.

## Adopting rather than rebuilding

The documentation is already here, in someone else's shape. You are adding a way in, not a new
structure.

- **Do not move or rename anything** to make it match a layout you prefer. Wiring works from where
  the documents already are.
- **The canonical file is whichever one already holds the shared rules**, if there is one. Point at
  it. Only create a new canonical file when no document plays that role.
- **An existing entry point is appended to, not rewritten.** Add a clearly marked section. The
  user's own text stays as it is.
- **A wiki, a Notion export, or a `docs/` tree with no index** needs an index before it needs entry
  points. A pointer into an unindexed pile sends the next agent nowhere useful.
- **Documentation outside the folder** — a hosted wiki, a shared drive — cannot be linked by relative
  path. Record the access route in the canonical file instead, and say it is outside.
- **Documentation under one tool's private path** — `.claude/`, `.cursor/`, `.codex/` — is reached
  by adding a root entry point that points into it, not by moving it out. The pointer is this
  skill's work; the move is a reorganization to propose, with the two costs step 4 lists.

## Per-tool filenames

One canonical file holding the shared instructions. Everything else is a thin pointer to it.
`AGENTS.md` at the folder root is the usual choice: Codex, Cursor and Copilot all read that filename.

| Tool | File it reads | Notes |
|---|---|---|
| Codex | `AGENTS.md` | `AGENTS.override.md` wins if present. One file per directory level, concatenated root-first, closer files override. Truncated past `project_doc_max_bytes`, default **32 KiB**. |
| Claude Code | `CLAUDE.md` | All discovered files are concatenated, not overridden. `@path` imports, max four hops. Everything under `.claude/rules/` loads too, every session. **Does not reliably read `AGENTS.md`** — see below. |
| Cursor | `.cursor/rules/*.mdc` | The `.mdc` extension is required; a `.md` there is ignored. Frontmatter `description`, `globs`, `alwaysApply`. Also reads root and nested `AGENTS.md`. |
| GitHub Copilot | `.github/copilot-instructions.md` | Also reads `AGENTS.md` anywhere in the repository, nearest first. Path-scoped: `.github/instructions/NAME.instructions.md` with an `applyTo` glob. |
| Gemini CLI | `GEMINI.md` | Or point `context.fileName` in `settings.json` at `AGENTS.md`. That is a change to the user's configuration — propose it, do not write it. |

Sources: <https://learn.chatgpt.com/docs/agent-configuration/agents-md> ·
<https://code.claude.com/docs/en/memory> · <https://docs.grok.com/build/agents-window/rules> ·
<https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/add-custom-instructions/add-repository-instructions> ·
<https://geminicli.com/docs/cli/gemini-md/>

**Claude Code and `AGENTS.md`.** The docs state that Claude reads `AGENTS.md` only when there is no
`CLAUDE.md` in the working directory or above it. So write a `CLAUDE.md` that imports it:

```markdown
# Project instructions

The canonical shared agent instructions for this folder are in `AGENTS.md`.

@AGENTS.md
```

**A tool that is not listed.** Find its official documentation and confirm the filename, the
locations, and how nested files merge. If you cannot confirm it, **create nothing** and report it as
unverified. A file at a guessed filename looks wired and is not.

## What the canonical file must say

If it already exists, check it covers these and add what is missing. Do not rewrite what is there.

- What this space is and what the material is.
- Which document to read before working — the index.
- How to find further documents and the real source material.
- Which source is canonical when a document and the material disagree.
- The boundaries: sensitive data, file changes, external execution.
- That unverified things are recorded as unverified, not assumed.
- **When a document goes out of date**, and that an agent reports it rather than silently editing.

That last one is what keeps the documentation from drifting again. Without it, this adoption buys a
few months.

## Keeping it current

```markdown
## Keeping this current
When one of these happens, say so before you finish, and name the document that is now wrong.
Do not edit documentation silently, and do not save it for later as a follow-up task.

| What happened | What is now out of date |
|---|---|
| You changed something a document states as a rule | That document |
| You settled a judgment rule that no document states | The topic document it belongs to, and the index |
| Source material moved, changed format, or changed its refresh cadence | Its entry in the source guide |
| You proceeded on an assumption you could not confirm | Wherever that assumption was needed |

Nothing else requires one. Routine work, one-off fixes, and anything already documented correctly
do not.

Make the edit in the same change as the work that caused it when the user has already asked you to
keep the documentation current, or when you are editing that document's own area and the fix is a
line or two. Otherwise report it and let the user decide. Either way the change appears in what you
report — never as a file they find altered later.
```

Keep the conditions few and specific. A list that fires on every task is ignored, and so is a vague
one: "keep the documentation up to date" changes no behavior.

## Pointer templates

Cursor, at `.cursor/rules/000-knowledge.mdc`:

```markdown
---
description: Where this workspace keeps its shared knowledge
alwaysApply: true
---
Read `AGENTS.md` at the repository root before working. It is the canonical shared instruction file.
```

Copilot, at `.github/copilot-instructions.md`, and Gemini CLI, at `GEMINI.md`: a sentence or two
pointing at `AGENTS.md`. Neither has an import syntax, so keep them short rather than duplicating
rules into them.

## Symlinks

Only after verifying they work for that tool, OS, and sharing method. On Windows they need Developer
Mode or elevation; Git stores them as plain text without `core.symlinks`; cloud-sync folders
materialize them as copies. A two-line pointer file has none of those failure modes.

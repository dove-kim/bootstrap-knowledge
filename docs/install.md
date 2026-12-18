# Install

Paths below come from the vendors' own documentation, read on **2026-11-27**. Re-check before relying
on them.

## One location covers three tools

Codex, Cursor and Hermes Agent all read the shared `~/.agents/skills/` convention. Install once there
and all three pick the skill up:

```bash
git clone https://github.com/dove-kim/bootstrap-knowledge.git
mkdir -p ~/.agents/skills
cp -r bootstrap-knowledge/skills/* ~/.agents/skills/
```

PowerShell:

```powershell
git clone https://github.com/dove-kim/bootstrap-knowledge.git; New-Item -ItemType Directory -Force "$env:USERPROFILE\.agents\skills" | Out-Null; Copy-Item -Recurse bootstrap-knowledge\skills\* "$env:USERPROFILE\.agents\skills\"
```

Codex and Cursor need nothing further. Hermes needs one config line — see its section below.

Claude Code does not read `~/.agents/skills/`; use its own section.

To share it with everyone working in one repository instead of installing per machine, commit the skill
to that repository's `.agents/skills/bootstrap-knowledge/`. Codex and Cursor both read that path from a
checkout; Hermes reads it after `hermes skills trust`.

## Claude Code

### Option A — plugin from this repository (recommended)

```
/plugin marketplace add dove-kim/bootstrap-knowledge
/plugin install bootstrap-knowledge@bootstrap-knowledge
```

`/plugin marketplace add` accepts an `owner/repo` shorthand, a Git URL, or a local path. The
repository's `.claude-plugin/marketplace.json` lists one plugin whose source is the repository root, so
the install picks up `skills/bootstrap-knowledge/` directly.

Update later with `/plugin marketplace update bootstrap-knowledge`.

### Option B — copy the skill

Claude Code loads skills from `~/.claude/skills/<name>/SKILL.md` (personal) and
`.claude/skills/<name>/SKILL.md` (project).

```bash
cp -r bootstrap-knowledge/skills/* ~/.claude/skills/
```

```powershell
Copy-Item -Recurse bootstrap-knowledge\skills\* "$env:USERPROFILE\.claude\skills\"
```

For a single project instead, copy into `<project>/.claude/skills/` and commit it.

Confirm with `/skills`.

## OpenAI Codex

Codex scans these locations for skill directories containing `SKILL.md`:

| Scope | Path |
|---|---|
| Project | `$CWD/.agents/skills`, `$CWD/../.agents/skills`, `$REPO_ROOT/.agents/skills` |
| User | `$HOME/.agents/skills` |
| Admin | `/etc/codex/skills` |

> `~/.codex/skills` is not a documented Codex path. Do not install there for Codex — although Cursor
> does read it, see below.

The shared install at the top of this page covers the user scope. For a project, commit the skill to
that repository's `.agents/skills/`:

```bash
mkdir -p <your-repo>/.agents/skills
cp -r skills/* <your-repo>/.agents/skills/
```

Confirm with `/skills` in Codex, or invoke it as `$bootstrap-knowledge`.

## Cursor

Cursor discovers skills at startup from:

| Scope | Path |
|---|---|
| Project | `.agents/skills/`, `.cursor/skills/` |
| User | `~/.agents/skills/`, `~/.cursor/skills/` |
| Compatibility | `.claude/skills/`, `.codex/skills/`, `~/.claude/skills/`, `~/.codex/skills/` |

So the shared install already works, and so does a Claude Code install — Cursor reads
`~/.claude/skills/` too. To keep it in Cursor's own directory instead:

```bash
cp -r bootstrap-knowledge/skills/* ~/.cursor/skills/
```

Invoke by typing `/` in Agent chat and selecting it, or let Cursor pick it from the description. To keep
it on for a whole session, use it as a Custom Mode (`Alt+Enter`). Discovered skills are listed under
**Customize → Skills**.

> Personal skills in `~/.cursor/skills/` are not sent to Cloud Agents unless you turn on
> **Settings → Agents → Sync Skills for Cloud Agents**. Skills in `~/.agents/skills/` are never copied
> to Cloud Agents. For a Cloud Agent or an automation, commit the skill to the repository's
> `.cursor/skills/` instead.

## Hermes Agent

Hermes keeps its skills in `~/.hermes/skills/`, organized by category:

```bash
mkdir -p ~/.hermes/skills/knowledge
cp -r bootstrap-knowledge/skills/* ~/.hermes/skills/knowledge/
```

Or point Hermes at the shared directory instead of keeping a second copy. Add `external_dirs` under
`skills` in `~/.hermes/config.yaml`:

```yaml
skills:
  external_dirs:
    - ~/.agents/skills
```

Non-existent paths are skipped silently. When the same skill name appears in more than one place, the
precedence is `project → ~/.hermes/skills/ → skills.create_dir → external_dirs`, and the shadowed copy
is logged.

For a project-level install, Hermes scans `<project-root>/.hermes/skills/` and
`<project-root>/.agents/skills/`, but only after you run `hermes skills trust` in that checkout.

Every installed skill is available as a slash command, so `/bootstrap-knowledge` works once it is loaded.

## Other agents

Both skills declare only `name` and `description` in their frontmatter and ship no scripts, MCP server
or hooks, so any agent that reads a `SKILL.md` directory and can read and write local files should run it
unchanged. Paths for agents other than the four above have not been verified against vendor
documentation — check your agent's own docs.

Where an agent has no skill support at all, point it at `skills/<name>/SKILL.md` directly;
each is a plain procedure document with no tool-specific calls.

## Verifying the install

**Invoke by name.** Describing the task is not a reliable test — see the next section.

In a folder with no documentation, run `bootstrap-knowledge`. It should begin by surveying the folder
read-only and should not write anything before asking you to confirm the structure.

In a folder that already has docs, run `knowledge-upkeep`. It should come back with a list of specific
changes and the evidence for each, and again write nothing until you agree to them.

If either starts writing immediately, the skill was not loaded and the model is improvising. If the
wrong one of the two runs, their descriptions are not separating cleanly — that is worth an issue.

## Starting a skill by describing the task

On Claude Code, asking in plain language — *"check whether the docs in this folder are still
accurate"*, *"이 폴더에 지식베이스 만들어줘"* — starts the matching skill. Verified for both skills on
2026-12-17. On Codex, Cursor and Hermes this has not been tested; invoke by name there.

Until 0.3.2 it did not work, and the reason is worth recording if you write skills of your own.

Both descriptions used to say what the skill does. Four runs in a row — two repositories, English and
Korean — the model read that, decided it could do the same, and handled the request itself. Both
skills were listed in the session's own skill inventory at the time, summarized in words matching the
request. Adding trigger words changed nothing.

These are **methodology** skills, not capability skills. A model cannot read a PDF unaided, so it
reaches for a tool. It can approximate *"check the docs against the code"*, so it does — and never
consults the skill. What it skips is the part that matters: the baseline, the single approval gate,
the evidence classification, and the separation of what it could not verify.

So the descriptions now lead with **what an agent gets wrong without the skill** rather than with what
the skill does. Both started on the first try after that change.

Either way, the entry points these skills write are the mechanism for applying without being asked:
they load with every session whether or not a skill does.

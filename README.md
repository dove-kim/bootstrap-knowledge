# bootstrap-knowledge

Two [Agent Skills](https://code.claude.com/docs/en/skills) that turn a folder you already have into a
small, verified Markdown knowledge base — and keep it that way — wired to the entry points your tools
actually read, so people and agents land on the same single source.

| Skill | Use it when |
|---|---|
| `bootstrap-knowledge` | The folder has no knowledge base yet. Survey, confirm, build, wire, verify. |
| `knowledge-upkeep` | Documentation already exists — yours or someone else's. Find what drifted, agree the changes, make them, wire what was never wired. |

- **Runs in** — Claude Code, OpenAI Codex, Cursor, Hermes Agent
- **Writes entry points for** — Codex (`AGENTS.md`), Claude Code (`CLAUDE.md`), Cursor
  (`.cursor/rules/`), GitHub Copilot (`.github/copilot-instructions.md`), Gemini CLI (`GEMINI.md`)

Those are two different lists. You run the skill in one of the first group; it wires whichever of the
second group your team actually uses.

It works on code repositories and on ordinary work folders alike: accounting, sales, HR, operations,
research. It does not assume you are in a software project.

## Why

Most "document your project" attempts produce either a wall of generated stubs nobody reads, or three
copies of the same rules in `AGENTS.md`, `CLAUDE.md` and a Cursor rule that drift apart within a month.

This skill does the opposite:

- **Survey first, write second.** It reads what is already there before proposing anything, and it
  changes nothing until you confirm the plan.
- **One canonical source.** The shared instructions live in exactly one file. Every tool entry point is
  a thin pointer to it, so a rule change is a one-file edit.
- **Describe sources, never copy them.** Balances, customer records, contracts and credentials stay
  where they are. The knowledge base says how to find and read them.
- **Task-oriented.** The hub README answers *"to do this work, what do I read first and which sources
  do I check?"* — not "here is a list of files".
- **Honest reporting.** It distinguishes what it executed from what it only confirmed by file layout,
  and it tells you what it could not read.
- **Run once, not every time.** You do not re-invoke it to get the benefit. The entry points it writes
  are what the next agent — yours or a teammate's — reads on its own.
- **It says when it has gone stale.** The canonical file carries a short, specific list of what
  leaves a document out of date, so the next agent raises it instead of working around it — and asks
  before editing, rather than rewriting your documentation behind you.

## What it produces

In the folder you point it at, after you confirm the plan:

```
<your folder>/
├── README.md             # extended: purpose + link to the hub (existing content preserved)
├── AGENTS.md             # canonical shared agent instructions (Codex, Cursor, Copilot read this)
├── CLAUDE.md             # thin pointer: `@AGENTS.md`
└── <hub>/                # name and location are yours to choose
    ├── README.md         # scope, reading order, task index, topic index
    ├── sources.md        # where the real material lives and how to find it
    ├── <topic>.md        # working knowledge, one topic per document
    └── upkeep.md         # how to add and update content
```

The hub folder is **not** fixed to `context/`. You pick the name, the location, and the document
language when the skill asks — headings and filenames are written in your language, not in English.

The hub `README.md` is the part that matters. It is organized by task, not by filename, so the first
thing a reader sees is the route from a job to the documents and the sources it needs:

```markdown
# orderflow-api knowledge base

What this covers: module ownership, the billing rules we keep re-deciding, how a release ships.
What this does not cover: live invoice data and customer records — see sources.md.

## By task
| I need to…             | Read            | Then check                        |
|------------------------|-----------------|-----------------------------------|
| Change an invoice rule | architecture.md | src/billing/InvoiceService.java   |
| Ship a change          | release.md      | the pipeline UI (via sources.md)  |

## Status
Confirmed from the repository: module split, table ownership, release flow.
Unverified: the per-country tax rules the billing code applies are not documented anywhere here —
do not infer them from the code. Last reviewed: 2026-11-27.
```

That last block is the habit the skill enforces everywhere: what is confirmed, what is still open, and
when it was last looked at.

## Install

### Claude Code

From this repository, as a plugin marketplace:

```
/plugin marketplace add dove-kim/bootstrap-knowledge
/plugin install bootstrap-knowledge@bootstrap-knowledge
```

Or copy the skill into your skills directory:

```bash
git clone https://github.com/dove-kim/bootstrap-knowledge.git
cp -r bootstrap-knowledge/skills/* ~/.claude/skills/
```

### Codex, Cursor and Hermes

All three read the shared `~/.agents/skills/` convention, so one copy serves them:

```bash
git clone https://github.com/dove-kim/bootstrap-knowledge.git
mkdir -p ~/.agents/skills
cp -r bootstrap-knowledge/skills/* ~/.agents/skills/
```

Codex and Cursor pick it up as-is; Hermes needs one line of config.

PowerShell equivalents, the Hermes config line, project- and repository-scope installs, and Cursor's
Cloud Agent caveat are in [docs/install.md](docs/install.md).

## Use

**Call them by name.** That is the only invocation path this project has verified:

| Tool | Explicit invocation |
|---|---|
| Claude Code | `/bootstrap-knowledge`, `/knowledge-upkeep` |
| Codex | `$bootstrap-knowledge`, `$knowledge-upkeep`, or pick from `/skills` |
| Cursor | `/` in Agent chat, then select it; `Alt+Enter` keeps it on as a Custom Mode |
| Hermes Agent | `/bootstrap-knowledge`, `/knowledge-upkeep` |

Describing the task instead — "build a knowledge base in this folder", "check whether these docs are
still accurate" — sometimes works, but **do not rely on it.** On Claude Code both skills were observed
sitting visible in the session's own skill list while the model answered the request its own way and
never called them. See [Known gaps](#known-gaps).

Run them **in the folder you want documented**. `bootstrap-knowledge` surveys, shows you a proposed
structure, asks the open questions once, and then writes the files. Day to day you invoke nothing —
the entry points do the work. Reach for `knowledge-upkeep` when the documentation has fallen behind,
when a new topic needs adding, or when a folder full of existing docs was never wired to anything.

## Update

```bash
cd bootstrap-knowledge && git pull
```

Then re-copy the skill directory if you installed by copy. With the Claude Code plugin install,
`/plugin marketplace update bootstrap-knowledge` refreshes it.

## Scope and limits

**Supported**

- Runs in Claude Code, OpenAI Codex, Cursor and Hermes Agent — each verified against that vendor's own
  documentation. Both skills declare only `name` and `description` and ship no scripts, MCP server or
  hooks, so other `SKILL.md`-reading agents should load them unchanged; those paths are not verified.
- Any local folder: code repository or business/work folder.
- Updating, extending and re-verifying documentation that already exists — including documentation
  these skills did not create, adopted in place rather than reorganized.
- Entry points for Codex (`AGENTS.md`), Claude Code (`CLAUDE.md` with an `@AGENTS.md` import), Cursor
  (`.cursor/rules/*.mdc` + `AGENTS.md`), GitHub Copilot (`.github/copilot-instructions.md` + `AGENTS.md`),
  Gemini CLI (`GEMINI.md`, or `context.fileName` pointed at `AGENTS.md`).

**Deliberately not done**

- No execution of the workspace's code, macros or scripts; no database connections; no network calls.
- No uploading or syncing your material anywhere.
- No moving, renaming or deleting your existing files — those need a separate approval.
- No copying of credentials, personal data or transaction records into Markdown.
- No invented filenames: every entry point is checked against current vendor documentation, and anything
  unverified is reported as unverified rather than asserted.

## Known gaps

The skills ask their users to separate what they executed from what they only confirmed on paper. The
same standard applied to this release:

- **Describing the task often does not start the skill.** Observed four times in a row on Claude
  Code — two repositories, two languages — with both skills listed in the session's own skill
  inventory and summarized there in words matching the request. The model answered the request its
  own way instead. These are methodology skills, not capability skills: a model cannot read a PDF
  unaided so it reaches for a tool, but it can approximate "check the docs against the code", so it
  does. Call the skill by name. See [docs/install.md](docs/install.md).
- **Installation is verified by execution; entry-point discovery is not.** The Claude Code plugin
  path was run on 2026-11-27 — marketplace add, install, and a component inventory reporting the
  skill and its references. Every entry-point filename and path was read from the vendor's own
  documentation on the same day, but no run of Codex, Cursor, Copilot or Gemini CLI was observed
  picking up a generated file.
- **End-to-end runs are recorded, but only by the author.** `knowledge-upkeep` has been run against
  a real multi-module repository and its output checked against the code. No run by anyone else is
  recorded, and `bootstrap-knowledge` has not been exercised end to end on a real workspace.
- **Copilot and Gemini CLI are wiring targets only.** Whether these skills themselves load in those
  tools was not checked — they appear in the second list at the top, not the first.
- **The entry-point table is duplicated between the two skills.** They install independently, so
  neither can reference the other's files. It has to be corrected in both places at once.
- **Auto-discovery reaches only agents that read local folders.** A chat environment with no file
  access will not pick these files up, and the skill says so rather than implying otherwise.

If you run it somewhere and it works — or does not — an issue saying which tool and what happened is
the most useful thing you can send.

## Repository layout

```
.
├── skills/
│   ├── bootstrap-knowledge/   # build from nothing
│   │   ├── SKILL.md           # the canonical skill — every tool reads this exact file
│   │   └── references/        # loaded only when the relevant step needs them
│   └── knowledge-upkeep/      # update, extend, adopt
│       ├── SKILL.md
│       └── references/
├── .claude-plugin/         # Claude Code plugin + marketplace manifests
├── .codex-plugin/          # Codex plugin manifest, for OpenAI directory submission
├── assets/                 # logo and composer icon
├── docs/install.md         # per-tool install guide
└── package.sh              # builds the submission ZIP into dist/
```

Each `SKILL.md` is a single source that every tool reads unchanged; the Claude and Codex manifests
both point at `skills/` rather than carrying their own copies.

The two skills install independently — someone may copy one directory and not the other — so neither
can reference the other's `references/`. The per-tool entry-point table therefore appears in both, and
a correction to one is wrong until it is made in both. That is the cost of the split, and it is noted
at the top of each copy.

## Contributing

Issues and pull requests welcome. Keep `SKILL.md` short and move long or tool-specific procedure into
`references/` — that split is what keeps the skill cheap to load.

Release notes live on the repository's [Releases](https://github.com/dove-kim/bootstrap-knowledge/releases) page.

## License

[MIT](LICENSE).

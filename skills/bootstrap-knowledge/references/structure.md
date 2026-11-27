# Structure reference

Read during step 3. Pick the smallest layout that fits, and grow into the next one only when the
document count actually demands it.

## Naming the hub

Use the name the user chose. Common choices: `context/`, `knowledge/`, `docs/knowledge/`, or a
local-language name. Do not default to `context`. In a code repository, prefer a name that will not
collide with an existing `docs/` build pipeline.

Below, `<hub>` stands for that folder.

## The templates are a shape, not wording

Everything in this file is written in English because the skill is. **The documents you write are in
the language the user chose at step 2.** When that is not English:

- Translate the headings. A Korean knowledge base with `## Start here` and `## By task` reads as a
  half-finished import.
- Translate the filenames too, or pick names in the user's language that say what the document answers.
  `sources.md` and `upkeep.md` are descriptions of a role, not required names — `자료안내.md` is fine,
  and so is keeping the English names if the user prefers them. Ask once at step 2 if it is unclear.
- Keep the structure: the task table, the as-of dates, the confirmed/unverified split. Those carry the
  value; the English words do not.

## Small workspace (start here)

```
<hub>/
├── README.md          # purpose, scope, reading order, topic index
├── sources.md         # where the real material lives and how to find it
├── <topic>.md         # one document per confirmed topic — usually 1 to 3 at the start
└── upkeep.md          # how to add and update content
```

## Medium workspace

```
<hub>/
├── README.md
├── sources.md
├── upkeep.md
├── <area-a>/
│   ├── README.md      # index for this area only
│   └── <topic>.md
└── <area-b>/
    ├── README.md
    └── <topic>.md
```

Add an area folder when it holds three or more documents and has its own readers or its own rules.
One document in a folder of its own is overhead.

## Hub README pattern

The README answers *"to do this work, what do I read first and which sources do I check?"* — so it is
organized by task, not by filename.

```markdown
# <Workspace name> knowledge base

What this covers: <scope>.
What this does not cover: <excluded>. For those, see <where>.

## Start here
<One paragraph: what this space is for and who works in it.>

## By task
| I need to… | Read | Then check |
|---|---|---|
| <recurring task> | [<topic>](<topic>.md) | <source, via [sources](sources.md)> |

## Topics
- [<topic>](<topic>.md) — <one line>

## Material
Real data lives outside this hub. [sources.md](sources.md) says where and how to find it.

## Maintaining this
[upkeep.md](upkeep.md).

## Status
Confirmed: <…>  ·  Decided by <user>: <…>  ·  Unverified: <…>  ·  Last reviewed: <YYYY-MM-DD>
```

## sources.md pattern

One entry per material group — not per file. For churning or numerous material, describe the rule
instead of enumerating.

```markdown
## <Material group>
- Purpose and scope: <what it is used for>
- Location: `<relative path>` (or: access route, if outside this folder)
- Format: <format>, key sheets/fields: <…>
- Period basis: <…>  ·  Refresh: <…>  ·  Last checked: <YYYY-MM-DD>
- Related: <links>
- Cautions: <access limits, formulas/macros, known gaps>
```

## Document conventions

- One fact, one canonical home. Everywhere else, link to it.
- Open each document with what it covers and what belongs elsewhere.
- Name files after the question or topic a reader would search for.
- Mark confirmed facts, user decisions, proposals, and unverified items distinctly.
- Give every figure, status, and period an explicit as-of date and scope.
- Record the reasoning and the exceptions alongside the rule.
- When sources conflict, record both with their evidence. Do not pick a winner silently.
- Link with relative paths. For external material, state the access condition instead of a path that
  only resolves on one machine or in one tool.
- Do not cap the document count — manage topic clarity, duplication, length, and navigability.
  Split a long document by question or task unit, then update the index.
- Keep one-off conversations, work logs, and completion reports out of the shared-rule documents.

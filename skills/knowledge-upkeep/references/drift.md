# Drift reference

Read during step 1. Goal: find where the documentation stopped matching the work, cheaply, while
changing nothing.

## How much to check

Scope by what the user asked, not by the size of the documentation.

- **"Is this still right?"** — check every claim that is cheap to check, sample the expensive ones.
- **"Add X"** — check only the documents X touches, plus the index. Do not open a general review.
- **"We changed Y, update the docs"** — start from Y, follow the links out of it one hop, stop.
- **No scope given** — ask. A full re-verification of a large hub is hours of reading, and most of
  the time the user has one document in mind.

Stop when the next document you open would not change the list you are going to propose.

## Cheap checks first

In this order. The early ones find real problems without judgment calls.

1. **Links.** Relative paths that do not resolve from the file they sit in.
2. **Index against disk.** Documents not in the index; index entries with no document.
3. **Paths named in prose.** A document that says `src/billing/` or `2026-Q1/ledger.xlsx` is making
   a checkable claim. Check it.
4. **Review dates.** Which documents carry one, how old, and which carry none at all.
5. **Source guide entries.** Does the material still live there, in that format, on that cadence?
6. **Figures with no as-of date.** Not necessarily wrong — but they cannot be verified, so they are
   unchecked, and that is worth reporting.

## What changed since the last review

- **In a Git repository:** `git log --since=<last review date> --name-only` shows which areas moved.
  Areas with heavy commit traffic and a document untouched since before them are the likely drift.
- **Elsewhere:** modification dates on the material versus the review date on the document that
  describes it. New files matching a documented naming convention — or breaking it — are both signals.
- **Either way:** a convention the documentation states, and recent material that does not follow it,
  is the most common real finding. The convention changed and nobody updated the document.

## Signals that a document is stale

- It describes a step, tool, or path that no longer exists.
- It names people, roles, or owners — these rot faster than anything else in a knowledge base.
- Its examples use a format the current material no longer uses.
- It states a rule that the recent material contradicts in several places.
- It was written in one sitting with everything else and never touched again, while the area it
  covers kept moving.

## Describing documents and governing documents

Before measuring a document against the material, settle which way the measurement runs.

A **describing** document says what is true: architecture notes, runbooks, API references, module
maps, onboarding guides. The material is the authority. Where they differ, the document is stale.

A **governing** document says what should be true: coding standards, review policies, security
rules, naming conventions, operating checklists. The document is the authority. Where they differ,
the material is in violation — and editing the document to match would be erasing the rule and
calling it maintenance.

Telling them apart is usually easy from the verbs. *"Requests are retried three times"* describes.
*"Retry at most three times"* governs. A document can switch between them paragraph by paragraph,
so mark sections where it does.

**Before suggesting that a rule be relaxed, find out whether anything else enforces it.** Look for a
linter or formatter config, a CI step, an editor config, a pre-commit hook, a build plugin. If the
rule lives in one of those too, changing only the prose leaves the tool enforcing the old rule: you
have replaced a document-versus-code disagreement with a document-versus-tool one, which is harder
to notice and no better. Report what the search found, including when it found nothing — that it
was checked is part of the evidence.

A count carries this finding better than an example does. *"The standard forbids X; there are 171
of them in main"* tells the user whether they are looking at a few strays or an abandoned rule.
Those two situations call for opposite decisions, and only the number separates them.

## What is not drift

**The list itself is in `SKILL.md`, at step 2**, because that is where classification happens and a
rule you read an hour earlier does not stop you writing the item down. This section is the reasoning
behind it; the list there is canonical.

Why these are hard to drop, in order of how often they slip through:

- **A missing topic nobody works on.** The most frequent false finding, because the gap is real —
  the document genuinely is not there. What is absent is the work. A folder named after a project
  that was abandoned, a company nobody applied to again, a process replaced two years ago: writing
  documentation for those is work nobody will read and nobody will maintain. Before listing a gap,
  find the material showing the work still happens.
- **Content worth gathering into one place.** It reads like an improvement and often is — but it is
  a reorganization, not drift, and it has its own approval. The giveaway: nothing is wrong, you
  would just arrange it differently. This is the one entry on the list that is not simply dropped.
  Where the duplication costs something you can state — the same procedure in three documents, so
  every change has to be made three times — it goes under **Out of scope** at step 2, named and
  left undone. Where the only argument for it is that you would arrange it differently, drop it
  like the rest.
- **A naming or layout choice you would have made differently.** You are checking someone else's
  documentation against the work, not against your preferences.
- **A short document.** Brevity is not incompleteness. A document that says what it needs to is done.
- **A language choice.** One document in another language is a decision until someone says otherwise.
- **Something that genuinely has not changed.** A document that was right and still is produces no
  finding. A review that returns nothing is a valid outcome and worth reporting as one.

A list padded with these is worse than a short list. The user has to read and reject each one, and
the real findings get less attention for it.

## What to record as unchecked

- Claims that would need running code, querying a system, or contacting a person to verify.
- Material you could not read: binary, locked, encrypted, out of scope.
- Documents in an area you were not asked to cover.

Unchecked is a reportable state, not a silent skip. A user who sees "I did not verify the tax rules"
knows more than one who sees nothing.

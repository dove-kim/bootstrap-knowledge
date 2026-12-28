# Verification reference

Load this at step 5. Load it also at step 4, the moment you have written or repaired a
self-maintenance clause — that clause is the part of this work most likely to look finished and
still do nothing.

## The self-maintenance checklist

> This checklist also exists in `bootstrap-knowledge/references/verify.md`. The two skills install
> independently, so neither can reference the other's files. **A correction made in only one of
> them is wrong until it is made in both.**

Check the clause you just wrote, and any clause already present, against all six:

- [ ] The canonical entry point lists the conditions that leave a document out of date — not only a
      link to the maintenance document.
- [ ] Each condition names which document goes stale.
- [ ] The list says what does *not* require a documentation change.
- [ ] It requires the agent to report a stale document, and limits editing without asking to the two
      cases that justify it: the user asked for the documentation to be kept current, or the fix is a
      line or two inside the area already being worked on.
- [ ] It never authorizes a documentation edit that the user would find only afterwards.
- [ ] The conditions are few and specific. A condition that fires on every task, or an instruction
      that only says to keep documentation current, counts as a failure here.

The last one decides whether any of it works. *"If you changed code, update the documents that
describe it"* fires on every task, so it is read as background noise and obeyed on none. A clause
that fails this check leaves the workspace where it was before the clause existed, while looking
like the problem was solved — which is worse than leaving it undone, because nobody looks again.

A clause already in place when you arrived gets the same six checks. It is a finding if it fails
them, and the evidence is the failing line, quoted.

## An as-of date and a review date are not the same thing

A document carrying figures, states, or periods needs an **as-of date**: the moment those values
describe. A rule document does not. *"No native SQL"* was not true on a particular date; it is a
standing instruction, and stamping it with one adds noise.

Every document needs a **review date**: when it was last checked against the material. Rule
documents included. A rule can go obsolete without a word of it changing — the thing it guards
against may be gone, the exception it carves out may have been removed — and nothing in the text
will say so. The review date is the only thing that tells the next run where to look first.

An agent that refuses to date a rule document is half right, and this skill used to make that easy
by calling both things the same thing. Name which one you mean:

- *As of 2026-03-11, the connection pool is 40.* — as-of
- *Checked against the code on 2026-03-11.* — review

Report a missing review date as **Unchecked**, not as drift. And do not add a date to a document
you did not otherwise verify: a review date you did not earn by actually checking is worse than
none, because the next run will trust it.

## A figure that appears in two documents

Where an entry point or an index repeats a number from a canonical document, read both and compare
the values directly. Summaries lose precision in one direction only — a range collapses to a single
value, a second limit drops out, a qualifier disappears.

Both of these passed every structural check before being caught by hand: a canonical document gave
a buffer pool as 1.5–2 GB where the summary said 1.5 GB; a canonical document gave a storage
ceiling as both a size and a retention period, and the summary carried only the size.

No link check or path check can see this. List every figure that appears in more than one document
and check them pairwise.

## Universal claims

A sentence shaped *"each X has a Y"* is a claim about a whole set, so verify it by counting the
set, not by checking one example. Observed: a document said *"each adapter has a README"* and
linked three; there were four adapters.

These sentences are usually true when written and go wrong silently when the set grows. Treat every
*each*, *every*, *all*, and *always* in the documentation as a check to run.

## Absolute and personal paths

No document, and least of all an entry point, carries an absolute path from one machine: a home
directory, a user name, a drive letter, a local install location. The entry point is the file every
contributor's agent reads, so a path that is correct for one person is wrong for everyone else.

This has passed inspection before, because the document was otherwise accurate and the path was
accurate — for its author. Replace it with the variable the project already uses, or with a
placeholder, and say in the report that you changed it.

## Checking non-disturbance

> This section also exists in the other skill's `references/verify.md`. **A correction made in only
> one of them is wrong until it is made in both.**

A clean tree at step 1 is what makes this checkable. `git status --short` and `git diff --stat` then
show exactly what you changed, because everything they show is yours. Outside Git, compare the
modification times you recorded at step 1.

**On a tree that was already dirty, those two commands prove nothing.** A file that was already
modified stays modified however much more you change it: the status letters cannot move, so the
check passes whatever you did. A line count does move, but nothing in it separates your lines from
the ones that were there when you arrived.

So when the tree is not clean, take a **content** baseline at step 1 instead — `git diff` for the
files you may touch, or a hash for each — kept outside the folder like every other working note of
yours.

Report non-disturbance as **executed** in exactly two cases: the tree was clean, or you took a
content baseline and compared against it. Anything else is **unverified**, and say which it was —
no baseline taken, or a baseline that could not settle the question.

**When you cannot write the baseline outside the folder** — a sandboxed session often allows no
path outside the workspace — do not fall back to writing it inside: that breaks a different rule and
leaves a file of yours in the user's folder. Hold it instead: capture the full `git diff` of the
files you may touch, verbatim, before your first edit, and keep it in front of you for the rest of
the run. That is still a content baseline and still settles the question. Say in the report that it
was held rather than written, so the user knows it did not survive the session.

**If you cannot check it, say so.** *"I believe I changed nothing else"* is a recollection, and this
is the one claim in the report where the user has no way to catch you being wrong — a file quietly
altered in a folder nobody versions may go unnoticed for months. Say what would have made it
checkable. Do not take the baseline now: the current state already includes whatever you did.

## When a check fails

Fix it before reporting, if it falls inside what the user approved. If it does not, it is a finding
for the next run, not a change to make now — say so plainly rather than widening the scope you were
given.

After any fix, re-run the affected checks. A fix that breaks something elsewhere is common.

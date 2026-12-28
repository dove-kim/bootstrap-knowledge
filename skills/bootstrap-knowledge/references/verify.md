# Verification reference

Read during step 6. Verification is read-only: no writes to source material, no network calls, no
printing of sensitive values.

## Checklist

The Content and Structure items below check, after the fact, the writing conventions set out in
`structure.md`. The list is kept self-contained so you do not have to open that file mid-check.

**Content**
- [ ] Every claim traces to material you actually read, or is marked as the user's decision, your
      proposal, or unverified.
- [ ] Figures, statuses, and periods carry an as-of date and a scope.
- [ ] Conflicts between sources are recorded with their evidence, not resolved by fiat.
- [ ] No sentence states an unverified thing as fact ("always", "must", "the policy is" with no source).

**Structure**
- [ ] Every internal link resolves, including relative paths from the file they sit in.
- [ ] Every document is reachable from the hub README's index.
- [ ] Every document in the index exists.
- [ ] No rule is stated in two places — one canonical home, links elsewhere.
- [ ] No reference cycle (A says "see B", B says "see A", neither holds the content).
- [ ] No absolute personal paths (`C:\Users\...`, `/Users/...`) and no links that only resolve in one tool.

**Safety**
- [ ] No passwords, tokens, keys, or connection strings.
- [ ] No personal data, account numbers, salaries, customer contacts, or transaction records beyond what
      the task required.
- [ ] Examples use fictional or de-identified values.
- [ ] Documents that point at restricted material say so.

**Non-disturbance**
- [ ] Existing files are unchanged, except the entry points you were approved to extend.
- [ ] Existing entry-point content was appended to, not rewritten.
- [ ] Nothing was moved, renamed, or deleted.
- [ ] No working file of yours was written inside the workspace at any point, including one you
      created and deleted again during the survey.
- [ ] Every change you are about to report is one the user approved. A change appearing for the
      first time in the report means they are reading about it instead of having chosen it.

**Entry points**
- [ ] Each file is at the documented path, under the documented name.
- [ ] Each points at the canonical source rather than restating it.
- [ ] `AGENTS.md` fits inside Codex's 32 KiB default limit.
- [ ] For Claude Code: a `CLAUDE.md` exists that imports `AGENTS.md`, since `AGENTS.md` alone is read
      only when no `CLAUDE.md` is present at or above the working directory.

**Self-maintenance**

> This list also exists in `knowledge-upkeep/references/verify.md`. The two skills install
> independently, so neither can reference the other's files. **A correction made in only one of
> them is wrong until it is made in both.**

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

## When a check fails

The response differs by kind. Do not treat every failure as something to quietly fix.

| What failed | What to do |
|---|---|
| Broken link, missing index entry, document not reachable, reference cycle | Fix it and re-check. No need to ask. |
| A rule stated in two places | Keep the canonical one, replace the other with a link, and say which you kept. |
| An unverified thing written as fact | Rewrite it as unverified, or ask the user. Do not delete the content. |
| Secrets, personal data, or copied source values | Remove immediately, then report what it was, where it came from, and that it was removed. |
| Absolute personal paths | Replace with a relative path, or with an access route if the material is outside the folder. |
| **An existing file changed that you did not intend to change** | **Stop. Tell the user what changed and show the difference. Do not revert it yourself** — an unrequested revert is a second unrequested change, and your copy of "before" may be wrong. |
| A working file of yours was written inside the workspace | Report it, even if you already deleted it. Say what it was, where, and when it existed. Deleting it does not undo the write, and the user is the one who gets to decide whether it mattered. |
| A change you made deliberately is not on the approved list | Report it apart from the rest: what you changed, that it was not approved, and that it can be reverted. Do not list it among the approved changes as though it had been. |
| An entry point is at a filename you could not verify | Remove the file and report it as unverified. A file that looks wired but is not is worse than none. |
| The update conditions are vague, or fire on every task | Rewrite them as specific cases, each naming the file that goes stale. An instruction that always applies is read as none. |
| The update conditions let an agent edit documentation without asking | Add the threshold back. Self-maintenance is a duty to notice and report; silent edits are the unrequested changes this checklist exists to catch. |

After any fix, re-run the affected checks. A fix that breaks a link elsewhere is common.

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

## Read-only link check

For a workspace small enough not to need tooling, check the links by hand while reading each document.

When the document count justifies a script, keep it read-only: it parses Markdown link targets, resolves
them relative to the containing file, and reports the ones that do not exist, plus any document not
referenced from an index. It must not modify files, reach the network, or print file contents — report
paths and counts only. Do not force automation onto a small workspace.

The script and anything it writes live outside the workspace. A checker that leaves its own output
in the folder it is checking has changed what it was meant to measure.

## Reporting what was verified

Separate these clearly, and never blur them:

| Level | Means |
|---|---|
| Executed | You ran the tool in the folder and observed the behavior |
| Confirmed by configuration | The file matches the documented name and path, but the tool was not run |
| Unverified | Not checked, or the documentation did not settle it |

Non-disturbance belongs to the first row only when you compared something: a clean Git tree, or the
baseline from step 1. Asserted from memory, it belongs in the third.

Also report what you could not read and what you did not look at. Do not start other agents or perform
real business operations to prove discovery works.

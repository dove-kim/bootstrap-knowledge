# Domain reference

Read during step 3. The lists below are **examples of candidate topics**, not a table of contents to
generate and not a closed set of domains. Write only the ones the material actually supports, and build
your own list when the work does not fit any of them.

## Rules that apply to every domain

- Do not decide national accounting standards, legal obligations, organizational policy, or approval
  authority on your own. If the material does not establish it, ask the user or leave it marked unverified.
- Examples in the documents use fictional or de-identified values. Never a real customer, account,
  salary, or contract.
- A document that merely *points at* sensitive material may itself need an access limit. Say so.
- Keep execution out of the knowledge work: contacting people, sending mail, distributing files, or
  writing to a database is a separate act that needs its own request.

## A domain that is not listed

Most work does not match one of the headings below — logistics, legal, clinical, manufacturing,
teaching, support, and every mixed folder. Do not force the closest listed domain onto it, and do not
skip the step. Build the list from the material instead, by answering four questions:

1. **What judgment repeats here?** The decision someone makes again and again — which bucket a record
   belongs in, whether two things are the same, when something is finished, what counts as an exception.
   Each repeated judgment is a candidate topic.
2. **What does that judgment rest on?** The source consulted to make it. That belongs in the source
   guide, with the judgment itself in a topic document that links to it.
3. **What breaks when it is wrong?** A wrong number in a report, a missed deadline, a customer told the
   wrong thing. The costly ones get written down first; the rest can wait.
4. **What must not be decided here?** Legal obligations, accounting standards, organizational policy,
   approval authority, retention rules, anything with a regulator behind it. These are recorded as
   confirmed only when the material states them — otherwise they are asked, or marked unverified.

Name the topics after the question a reader would search for, not after the domain. "Which quarter does
a shipment count in" beats "logistics rules".

If the folder mixes domains — most business folders do — do not pick one. Write a topic per repeating
task and let the index group them.

## Code project

- Structure: module map, what each area owns, where to start reading.
- Development rules: branching, review, commit conventions, code style that is actually enforced.
- Domain policy: business rules encoded in the code and *why* they are that way.
- Testing: how to run tests, what is and is not covered, fixtures and their meaning.
- Build and deploy: commands, environments, configuration sources, secrets handling (reference only).
- Operations: logs, monitoring, common failures and their first response.

## Accounting and finance

- Per-file purpose and reference period.
- Item definitions — what a column or account actually means here.
- Units and currency, and the rounding and conversion rules in use.
- Aggregation and reconciliation method: which figure is derived from which source.
- Close procedure, with its sequence and its checkpoints.
- Link to supporting documentation (evidence) for each figure.
- Review criteria: what makes a number wrong, and who notices.

## Sales

- Definitions: prospect, customer, owner, pipeline stage — with the boundary between stages.
- Duplicate determination: what makes two records the same entity.
- Update method and cadence.
- Contact history: where it lives, what gets recorded.
- Aggregation basis: as-of date, inclusion rule, what the reported number counts.
- Access limits on customer data.

## Operations and administration

- The work flow, end to end.
- Input and output material at each step.
- Approval steps and who holds each one (as confirmed by material, not assumed).
- Exception handling: what to do when the normal path fails.
- Checklists for the recurring runs.
- Handover: what a newcomer needs in their first week.

## Research and analysis

- Sources and their provenance and licence.
- Collection and processing method, including the transformations applied.
- Metric definitions — the formula and its denominator.
- Reproduction procedure: from raw material to the published figure.
- Known limitations and what the result does not support.
- Verification method and what was actually verified.

## HR and personnel

Treat as restricted by default. Describe where material lives, who may access it, and the procedure.
Do not copy personnel records, salaries, evaluations, or contact details into the knowledge base.

---

## Maintaining this file

Adding a domain means appending a section here, in the same shape: a heading and a short list of
candidate topics, never a procedure for doing that work.

Split this file into `references/domains/` with an index when it passes **ten domains or 8 KB** —
below that, the index costs more to read than the split saves. The lists are deliberately short; a
domain that needs more than a dozen lines is a sign the detail belongs in the knowledge base this skill
produces, not in the skill itself.

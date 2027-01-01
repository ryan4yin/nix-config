---
name: architecture-design
description: >
  Use when proposing or reviewing system architecture, cloud environments, network or identity
  boundaries, shared infrastructure, or a migration and cutover plan. Trace the existing decision,
  compare alternatives and test whether people and systems can carry out the design and recover.
---

# Architecture design

Start with the outcome the user needs. A proposal is a hypothesis. A request for a design or review
authorizes analysis only.

## Find the constraints before choosing components

Separate hard requirements from preferences. Find the current path in configuration and the reason
for it in the last relevant change, decision record or incident. Look beyond the proposed diff.
Check whether a newer requirement supersedes that reason. Distinguish declared, deployed and
observed behavior. When evidence is missing, say which decision depends on it and where to check.

For a new system, start with one representative workload and the people who will operate it. Ask
only for missing facts that would change the recommendation. Never invent an availability target,
security policy or on-call team to fill a gap.

## Walk the design

Follow one request or write from origin to durable effect. Follow one operator change through the
same system. At each boundary identify who can change the outcome, what enforces the constraint, and
what happens if the step fails halfway. Check a permitted path and a path that must fail.

- For infrastructure, access, isolation or cost, use
  [cloud infrastructure](references/cloud-infrastructure.md).
- For a transition with live traffic or persistent state, use
  [migration and cutover](references/migration-and-cutover.md).
- When a disputed assumption could reverse the choice, see
  [decision examples](references/decision-examples.md).

## Choose and challenge

Compare keeping the current design with the smallest viable change against the same workload,
failure and budget. For each difference, name the requirement it satisfies and the operating cost or
risk it adds. Drop changes whose only justification is a template default or convention.

Try to break the preferred option. Which single failure or new fact would change the decision? For a
consequential decision, an independent reviewer can test the constraints against the proposal
without seeing your verdict. Check objections against the evidence before adopting them.

Lead with the recommendation, decisive evidence and smallest correction. For each proposal, state
what would reverse the choice. Make the decisive constraint visible even in a short review.

- For dedicated capacity, say who needs it, why the existing path falls short and when it could be
  shared.
- For independent approval, name each actor's rights and what prevents self-approval.
- For timed transitions, put the budget calculation in the verdict. Show `latest failure + recovery`
  against the deadline and `deadline - recovery` against the last check. Name the writers to fence
  and say how to preserve acknowledged writes after handover.

Omit unrelated checks. Keep the response proportional to the decision.

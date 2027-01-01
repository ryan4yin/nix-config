---
name: solution-design
description: >
  Use to design or review a technical approach, system architecture or rollout, and before starting
  or resuming a multi-stage operation whose next step depends on state established earlier.
---

# Solution design

Start with what must be true when the user needs the result. A request for a design or review
authorizes analysis only. Focus on the decisions that could change the outcome.

## Work backward

Recover the goal, constraints and prior decisions from the request, handoff and relevant project
evidence. Separate requirements from preferences. Look for assumptions the user should not have to
spell out. Who gains access? What becomes slower, more expensive or dependent on a new point of
failure? Which existing capability would disappear?

For each later step that might fail, identify what it consumes, where that state comes from and how
long it must survive. Find the last chance to establish it. Before crossing that point, verify the
prerequisite and how the next actor will use it. If evidence is missing, give a conditional answer,
name the blocking fact and check it before proceeding. A successful first step proves only that
step.

## Walk the real path

Trace one representative request, record or artifact through the proposed mechanism. Separate who
starts the work from where it runs and what handles the data. Include intermediaries, temporary
state and the people who can change the result. Interrupt the path at its weakest point. What can be
resumed, what must be repeated and what could be lost?

- For system boundaries or shared components, use [architecture](references/architecture.md).
- For infrastructure, access, isolation or cost, use
  [cloud infrastructure](references/cloud-infrastructure.md).
- For data movement, imports or synchronization, use [data migration](references/data-migration.md).
- For a live handover or rollback, use [migration and cutover](references/migration-and-cutover.md).
- When a disputed assumption could reverse the choice, see
  [decision examples](references/decision-examples.md).

## Choose and challenge

Compare keeping the current design with the smallest viable change against the same workload,
failure and budget. For each difference, name the requirement it satisfies and the operating cost or
risk it adds. Drop changes whose only justification is a template default or convention.

Try to break the preferred option. Which single failure or new fact would change the decision? For a
consequential decision, an independent reviewer can test the constraints against the proposal
without seeing your verdict. Check objections against the evidence before adopting them.

Lead with the decision, supporting evidence and what would reverse it. If a later capability
matters, include the smallest demonstration that would prove it works with the output of this step.
Until then, say what remains unverified. If blocked, identify the smallest viable change.

Before adding an intermediary, tell the user what it can see, how it limits performance and what
happens if it fails. Consider these costs even when the user did not specify a preferred route.

At handoff or resume, check the actual state against the agreed plan. Carry forward the constraints,
the evidence the next step needs and any unverified assumptions. Recheck the affected decisions if
the route, actors or timing change. Keep routine work brief.

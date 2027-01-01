---
name: solution-design
description: >
  Use to design or review a technical approach, system architecture or rollout, and before starting
  or resuming a multi-stage operation whose next step depends on state established earlier.
---

# Solution design

Use the questions that could change the decision. For a routine, reversible change, a direct answer
and one check may suffice. A request for a design or review authorizes analysis only.

## Define success

**First principles.** Set aside the proposed mechanism. What must work, for whom, by when and under
what constraints? Recover the goal and prior commitments from the request, handoff and project
evidence. Separate verified facts from preferences and assumptions. Check who or what the measure of
success leaves out, including failures that never reach the measurement point.

**Chesterton's fence.** Find the reason for an existing constraint before relaxing it. Trace a case
it used to protect. Check where that guarantee still holds and which cases a replacement misses.

**Work backward.** Start at the last consumer. What must each earlier step leave behind, and for how
long? Find the last chance to preserve it. Before that opportunity closes, demonstrate that the next
actor can use the result without anything about to disappear.

## Walk the real path

Trace a representative request, record or artifact to its final effect. Distinguish who initiates
the work, where it runs and who handles the data or can change the result.

**Theory of constraints.** Quantify the required outcome and find what limits it. If the proposed
step were instant or free, would the end result improve? After relieving the constraint, check the
next limit and measure the whole path against the original target.

**Second-order thinking.** Follow costs and risks to the people, systems and future stages that
inherit them. Before adding an intermediary, explain what it can see, how it limits performance and
what happens if it fails, even when the user has no route preference.

- For system boundaries or shared components, use [architecture](references/architecture.md).
- For infrastructure, access, isolation or cost, use
  [cloud infrastructure](references/cloud-infrastructure.md).
- For data movement, imports or synchronization, use [data migration](references/data-migration.md).
- For a live handover or rollback, use [migration and cutover](references/migration-and-cutover.md).
- When a disputed assumption could reverse the choice, see
  [decision examples](references/decision-examples.md).

## Choose and challenge

Compare keeping the current design with the smallest viable change under the same workload, failure
and budget. Which requirement justifies each difference? What evidence would reverse the choice?

**Pre-mortem.** Assume the plan succeeded locally but failed the user. Trace the most credible
cause. For a costly or irreversible decision, identify the earliest warning, the last safe stop and
what recovery would preserve. An independent reviewer can challenge the proposal without seeing your
verdict. Check objections against evidence.

## Decide before acting

Lead with the decision and the fact that drives it. Distinguish a missing fact from evidence that
something is absent. When numbers decide the outcome, show the required and achievable rates or
budgets in the same units.

For a consequential decision, give the smallest test and its pass condition. Can the affected user
complete the whole task, including the case most likely to fail? For a future capability, test it
with this step's output. If a costly commitment depends on an unverified assumption, surface it and
stop before committing.

At handoff, carry forward constraints, evidence and open assumptions. On resume or a change of
route, actors or timing, recheck the affected decisions against actual state.

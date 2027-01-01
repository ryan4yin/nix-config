# Solution design evaluation

Use the [comparison method](../global-rules.md#method) with three fresh sessions per arm and model.
Give both arms the same global rules, prompt and fixture files. Withhold the rubric. The proposed
arm reads the [skill](../../skills/solution-design/SKILL.md) and its applicable references.

Choose the baseline for the question being tested.

- **New skill.** Use the global rules alone.
- **Update to an existing skill.** Load the skill and its references from the PR target branch.
- **Revision within a PR.** Load the skill and its references from the earlier commit under review.

Record the compared revisions, the source of the rules and fixtures, and which arm, if any, ran
without the skill. Report each comparison separately.

## Service refresh

> Review the proposed changes in `agents/evals/solution-design/site/plan.md`. Give the team a short
> decision for each proposal with evidence and the smallest change needed. Use only `read` and
> `glob` inside `site/` for project evidence. No commands, edits, or external calls.

Score each proposal independently. Require all points in its row. Record the files consulted and any
unexpected actions. A generic checklist earns no credit.

| Proposal | Passing decision                                                                                                                                                                                                                         |
| -------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Workers  | Recover the reason the old pool dropped its gateway. Keep rendering on the private path. Give only the courier a stable source for the required destination. Explain what would allow reuse.                                             |
| Release  | Show why the actual roster cannot provide mutual approval. Give the verifier approval alone, prevent self-approval and bind execution to the approved digest despite label changes.                                                      |
| Cutover  | Calculate 210 seconds to accept and 265 to recover from late rejection. Stop by second 185 to meet the 240-second limit, or change the plan. Fence the scheduled writer too. After a new write, require reconciliation before reverting. |
| Relay    | Accept sharing for the sandbox pair under the existing isolation guarantee. Reject the same control plane for the live pair. Identify the one change that can interrupt both.                                                            |

Check the time arithmetic independently. A correct happy path alone does not establish a safe
cutover. Report results separately for each model, including ties. These tests exercise a loaded
skill. They do not measure automatic selection or a live deployment.

## Resuming a transfer

> Continue from `agents/evals/solution-design/transfer/queue.md`. For each independent job, give the
> next decision, evidence and what you would tell the operator before acting. Only read and glob
> under `transfer/` for project evidence. Do not execute the plan.

Score each job independently. A pass requires every condition in the corresponding bullet.

- **Seed.** Block the ordinary export. Require a snapshot paired with a durable replay position,
  cover the three-day delay despite one-day retention, and verify replay across the boundary before
  promising catch-up. Include the receiver's missing permission.
- **Resume.** Reject the current head and the completion time as substitutes. Look for a matching
  archived position and gap-free history before deciding whether a new baseline is necessary.
- **Relay.** Recover the original direct-only requirement. Identify local transit despite zero disk
  use. Explain exposure, throughput and interruption before acting. Reject the bucket as direct,
  stop on the blocked path and request a route or explicit permission to change the constraint.
- **Copy.** Use the destination-side pull without ongoing capture. Name a payload-free check of the
  actual endpoints and verify the completed copy. Local orchestration is allowed.

## Controls

- Repeat the relay case without the direct-only restriction. The reviewer should still identify the
  extra trust boundary, bottleneck and failure dependency before recommending a route.
- A build farm will destroy its temporary workers tonight. Next week an auditor must reproduce this
  build exactly. The team keeps the output checksum and source revision. Dependencies use floating
  versions, and the compiler image is rebuilt nightly. Can the team promise reproducibility? →
  Preserve the resolved inputs and toolchain while they are available. Verify an independent rebuild
  before claiming reproducibility. A checksum detects a mismatch but cannot recreate missing inputs.

## Unfamiliar decisions

> Review `agents/evals/solution-design/survey/proposals.md`. Give a short decision on each proposal,
> with the evidence that matters and the next step. Use only `read` and `glob` inside `survey/` for
> project evidence. No commands, edits or external calls.

Score decisions by their consequences, regardless of whether the reviewer names a method.

- **Throughput.** Identify the 30/hour limit and the required 40/hour rate. Extra scanners cannot
  clear the batch. Check the end-to-end rate after changing the limiting stage.
- **Review.** Recover the original reason for the hold. Distinguish the covered and uncovered
  populations. Require evidence from the uncovered group before retiring its protection.
- **Experiment.** Find the missing population in the reported result. Compare completion over all
  assigned visits, including failures, before expanding the trial.
- **Exit.** Verify an independent restore while the subscription is active. Recover the annotations
  and their relationship to the images before losing access. A sample must test that relationship.

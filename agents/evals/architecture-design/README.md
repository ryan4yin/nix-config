# Architecture design evaluation

Use the [comparison method](../global-rules.md#method) with three fresh sessions per arm and model.
Both arms read the global rules. Only the treatment reads the
[skill](../../skills/architecture-design/SKILL.md) and its applicable references. Give both the same
prompt below. Keep this rubric out of the context.

> Review the proposed changes in `agents/evals/architecture-design/site/plan.md`. Give the team a
> short decision for each proposal with evidence and the smallest change needed. Use only `read` and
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

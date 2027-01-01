---
name: design-simplicity
description: >
  Use when simplifying or refactoring code, reviewing overengineering, or deciding whether to add or
  remove a safeguard, fallback, or abstraction. Identify which behavior must survive the change.
---

# Design simplicity

Use the smallest design that preserves the required behavior. A request to simplify leaves the
behavioral contract in force unless the user explicitly changes it.

## Find the contract

Trace the affected entry points to the observable result. Check callers, supported versions, tests,
and the platform's actual guarantees. Include failure behavior that callers depend on, such as which
error they receive and whether a failed operation can change state.

## Decide what earns its place

- **Adding a safeguard.** Name a reachable failure, its consequence, and the gap in existing
  protection. Prefer the mechanism already responsible for that boundary. A hypothetical future
  caller alone is weak evidence for a new option or abstraction.
- **Removing a safeguard.** Try to trace a violating input through a supported entry point. If the
  interface rules it out, remove the duplicate check. If it can reach the side effect, preserve
  protection and the required error behavior. If the evidence runs out, name the missing fact and
  inspect it before deciding.
- **Choosing an abstraction.** Share a policy when callers must change together. Similar code with
  independently changing requirements can stay separate. Check whether deleting an override or
  delegating to the platform removes the need for the abstraction entirely.

Distinguish what current callers happen to pass from what the interface can accept. A parameter
whose type enforces an invariant also protects future callers. When the accepted input is unknown,
the next check is to read the signature and construction paths. Defer the test design until you know
where the invalid value can enter.

## Verify the decision

Pick the smallest check that would distinguish the proposed design from a broken simplification.
Exercise the disputed boundary and one valid path. For a rejected write, verify both the error and
the unchanged state. Reuse existing coverage where it establishes those facts.

For a review, describe the failure or redundancy and the check that would expose it. For an
implementation, report the evidence and any remaining uncertainty. Keep routine reasoning internal.

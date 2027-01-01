# Migration and cutover

## Prove the transition can run

Identify the actor and permissions for each operation. Establish when temporary access and copies
expire and who verifies their removal.

For each stage, identify the authoritative copy, readers, writers and the condition for advancing.
Include jobs, retries, queues, webhooks and one-off imports. Check version compatibility in the
mixed state. Fence every writer that could still reach the old copy and verify the last accepted
write arrived before handing over ownership. Account for cached routes and open connections.

## Budget the failure path

Use measured durations or label estimates. For backlog, use net drain rate while writes continue. If
incoming work matches or exceeds replay capacity, waiting alone cannot catch up.

Measure from the agreed start of interruption until users can write again. Sum sequential steps on
the successful path, including validation. Overlap only independent work. For each failure point,
include the time to restore service, verify it and reopen writes. If recovery time is unknown,
require a timed rehearsal before promising the window. Forward and reverse durations can differ.

Show `latest failure + recovery` against the deadline and `deadline - recovery` against the last
check. After reordering steps, recalculate the last possible failure, including the switch itself.

Cross-check the margin. The time by which recovery exceeds the deadline must equal the time by which
rejection misses the safe abort point. If the two calculations disagree, recompute before giving a
verdict. When validation can finish too late, shorten the critical path or abort early.

## Locate the point where reverting changes meaning

Before new writes, verify the old service is current, ready and able to resume as sole writer. After
the first new acknowledgement, trace that write through a proposed reversal. If it would be lost,
keep the new copy authoritative until writes can be fenced, reconciled and verified, or recover
forward. Restoring a route or release alone cannot restore missing state.

Verify representative reads and writes, background processing, access and alerting. Retire old paths
and temporary access only when their consumers and recovery duties have ended.

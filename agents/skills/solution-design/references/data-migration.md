# Data movement and continuity

## Follow the bytes

Identify the sender, receiver and every process or store that handles the payload. A remote job can
be controlled locally. A local pipe or forwarding tunnel still carries data through the client, even
without a file. A staging service adds another hop. If direct transfer is required, stop when the
endpoints cannot connect and surface the missing prerequisite before proposing a different path.

Compare viable routes for exposure to additional systems, throughput on the slowest link, transfer
charges and what happens on disconnection. Explain the material differences before starting. Verify
the actual path using connection or job metadata and byte counters without inspecting the payload.
Check destination completeness independently of transport success.

## Establish what the next run can consume

For a one-time copy, verify the requested point in time and destination integrity. For a continuing
sync, first verify that the chosen method can bridge the initial state and later changes.

- Before taking the baseline, establish how the snapshot and replay position will describe the same
  boundary. Confirm capture and replay permissions and enough retained history for the copy, delay
  and recovery. Arrange durable capture in time to cover concurrent writes.
- Keep the snapshot identity and its matching checkpoint together. Verify the receiver can resume
  there and account for changes across the boundary without gaps or duplicate effects. Report what
  was demonstrated before promising an incremental run.
- If the checkpoint is missing, check for an equivalent recorded boundary and continuous history. A
  finish time or current log position alone cannot establish continuity. If it cannot be recovered,
  explain the gap and the cost of a new baseline before repeating work.

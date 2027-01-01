# Rehearsal record

Times include all steps from the write fence and are sequential. The freeze ends when clients can
write again. The same limit applies on failure.

| Step                                                                              | Seconds |
| --------------------------------------------------------------------------------- | ------: |
| Drain after fencing all writers                                                   |     130 |
| Switch endpoint                                                                   |      35 |
| Validate read-only target                                                         |      45 |
| Restore and verify old service after any failed check, including reopening writes |      55 |

The last check can reject at the end of validation. Enabling writes on success is instantaneous.

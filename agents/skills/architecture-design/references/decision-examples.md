# Decisions that change with the evidence

## Keep a second endpoint?

A legacy client pins a hostname. A new service accepts the same hostname and certificate, and the
client passes a compatibility test. Keep the public name and change its backend. A second name would
add certificate renewal, routing and monitoring work without helping that client.

If the client also pins a key that cannot move, changing the backend may strand it. Verify the
handshake with the oldest supported client. Keep the old termination path until that client can
rotate its pin. A second hostname alone would still fail the original contract.

## Split a messaging service?

Two teams want faster releases. Separate topics and per-team access already isolate their messages.
If the only delay is a shared review queue, delegate topic-level changes and retain the cluster.
Check that one team cannot change another team's retention policy.

If one team's bursts can starve the other, measure lag under contention. Use broker quotas if they
bound lag within the agreed limit. Independent capacity becomes worth its idle cost when the shared
broker cannot meet that limit. Revisit the choice when peak demand or isolation guarantees change.

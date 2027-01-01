# Cloud infrastructure

Use only the sections that affect the choice.

## Access and releases

Walk a change with the **actual roster**. Assign the proposer, approver and executor to distinct
people where independence is required. Count eligible people after exclusions. If nobody can
approve, identify the missing capability before granting anyone more authority. Check whether an
operator can approve their own request through another group or service identity.

Follow what the approval covers through execution. Who can change the build definition, replace the
artifact, retarget a name or edit the deployer after review? Bind approval to immutable inputs and
verify the deployed identity. Suppose a mutable input changes between approval and execution. The
approved bytes must still ship or the change must require fresh review.

## Network and isolation

Trace resolution, route, egress identity, destination policy and application authorization for each
distinct traffic requirement. Include return traffic and bootstrap dependencies. Find the actual
enforcement point before adding another rule. A working outbound path alone says little about which
destinations are allowed.

Check sharing separately for data access, control over configuration and availability. Pick one
operator mistake or dependency outage. List every tenant it can interrupt, including through shared
controllers, quotas or updates. Verify the required isolation with both an allowed flow and a denied
one, and test the fault boundary separately.

## Cost and capacity

Compare fixed charges, traffic volume and direction, idle capacity, and recovery headroom over the
same period. Include operating work and the cost of a second environment during migration. If rates
or demand are unknown, identify the break-even condition instead of guessing a bill.

For a dedicated resource, explain why an existing path cannot serve the workload, who needs the
exception and when sharing would become viable. For a tighter limit, check how bursts, contention
and loss of one failure domain affect the service objective.

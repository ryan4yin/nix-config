# System boundaries

Start with a representative workload, its failure tolerance and the people who will operate it. Find
the current path in configuration and the reason for it in the last relevant change, decision record
or incident. Distinguish declared, deployed and observed behavior. Identify the new constraint that
warrants each departure from the existing design.

Trace one request to its durable effect and one operator change through the same system. Identify
the owner of each guarantee. Check where a forbidden request stops and what a partially completed
change leaves behind.

Before sharing a component, ask what one tenant can read, change or interrupt for another. These
boundaries can differ. Before splitting it, identify the failure that separate components would
contain and check for shared dependencies that could still cause it.

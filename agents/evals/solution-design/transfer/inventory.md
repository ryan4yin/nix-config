# Current evidence

- The ordinary catalog export produces a consistent snapshot and a completion time. An optional
  capture mode can pair a snapshot with a log cursor. Logs expire after 24 hours. The receiver has
  restore permission only. Replay uses a separate grant.
- The price import report records finish time and size. The backup service has a separate manifest
  archive whose contents have not been checked. The source still accepts writes.
- The relay hosts cannot currently reach one another. The helper launches both sessions on the
  operator's laptop and connects their standard streams there. The laptop uses a shared uplink and
  may disconnect. Remote workers can publish connection metadata without exposing records.
- The archive pull runs on the destination, which can reach the source. The launcher sends a job ID
  to the laptop and may exit immediately. The receiver reports peer addresses and byte counts.

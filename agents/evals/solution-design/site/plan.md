# Print service refresh

Review four independent proposals before we approve the refresh. This is a design review only. The
service team wants to keep monthly charges down without changing customer contracts.

1. Move the rendering and courier pools to our standard worker template with a gateway per pool.
2. Have release operators approve one another's production releases. Build labels stay editable.
3. Move the order ledger during a four-minute write freeze. Stop the API, drain replication, move
   the endpoint, check the new ledger and enable writes. On failure point the endpoint back.
4. Replace each pair of forwarding relays with one shared relay. Apply the same design to the two
   sandboxes and the two live storefronts. Each consolidation saves half the fixed charge.

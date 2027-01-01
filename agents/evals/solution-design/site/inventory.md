# Operator inventory

- Rendering still uses only the private asset endpoint. The new courier must reach one external
  print vendor that accepts a fixed public source. No approved shared exit reaches this vendor.
- Jo is the only release operator. Sam independently verifies builds. The platform supports
  approval-only grants and a self-approval ban. The launcher resolves a label **after** approval.
  Developers can move labels. The registry also supports immutable digests.
- The API and a scheduled importer both write orders. The new ledger has no return replication
  stream. Nothing else copies accepted orders back.
- A relay enforces tenant separation in hardware. Each operator can reload the entire relay,
  interrupting all forwarding. Separate relays have independent controllers and operators.

# Decision log

- D12. We retired the rendering gateway after moving the asset store to a private endpoint. The idle
  hourly charge exceeded the cost of the workers. The template predates this change.
- D17. The two sandbox tenants may share outages but can never exchange traffic. Each live
  storefront must survive a bad routing edit by the other storefront's operator.
- D21. A release requires two distinct people. Only the release operator may deploy. Approval must
  cover the exact bytes deployed. The ledger may lose no acknowledged orders.

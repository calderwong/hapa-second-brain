# Second Brain interfaces in this retained edition

This public checkout and `hapa-second-brain-node` share one project ID. The latter is the native checkout’s GitHub destination. Keep the registration attached to the native owner. This source inspection supplements the [protocol map](../docs/HAPA_PROTOCOL_PARITY.md) without certifying a live corpus.

In this revision, the [Python server and CLI](../second_brain.py) default to `127.0.0.1:8766` for `serve`. The README’s `8788` example supplies an explicit override. Verify the active service and database root before using either. The HTTP reads below have no application bearer check. Keep them on trusted loopback. Even local commands can initialize storage, so follow the [data boundary](../docs/DATA_BOUNDARY.md) and use an isolated fixture for comparisons.

Prefix commands with `python3 second_brain.py` from this root. The [web client](../public/app.js) and Electron shell share the same service. Keep all query text and returned evidence private.

| Capability | API | CLI | UI | Data source | Auth | Verification | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Identify the service | `GET /health`, `GET /api/capabilities` | `health`, `capabilities` | No dedicated full capability report confirmed | Process settings and available database state | Trusted loopback or local CLI | Compare the reported identity, available features and actual listening port. Do not infer corpus freshness from health. | partial |
| Check the protocol response | `GET /api/smoke?dry_run=1` | `smoke --dry-run` | Desktop launch is separate | Smoke steps and local store | Authorized fixture environment | Compare `ok`, step results and error fields. The smoke response does not test Electron. | partial |
| Retrieve source context | `GET /api/context`, `GET /api/search/hybrid` | `context QUERY`, `search QUERY` | Context and Items | SQLite content, search and source references | Private local reads | Use matching mode, filters and limits. Compare a fixture source ID with its evidence in the context packet. | partial |
| Resolve a Wiki article | `GET /api/articles`, `GET /api/articles/{slug}` | `article SLUG` | Wiki | Indexed article records | Private local reads | Compare the same slug and body against the intended revision. A source file alone cannot demonstrate indexing. | partial |
| Find node capabilities | `GET /api/node-capability-skills` | `node-capability-skills --node-id ID` | Nodes + Skills | Node and capability projections | Private local reads | Match the node ID and board reference where present. Check native registration and runtime separately. | partial |
| Inspect refresh history | `GET /api/grouping-refresh`, `GET /api/sync/status` | `grouping-refresh`, `sync-status` | Refresh Map | Refresh registry and sync state | Private local reads | Compare source identity and last refresh time. Leave recomputation, imports and listener startup out of this check. | partial |

# AGENTS.md

## Node Role

`hapa_second_brain` is the local-first memory, retrieval, provenance, and Hapa ecosystem context node. It owns the SQLite Second Brain database, the operator web UI, the Python CLI/API server, and the Electron desktop shell that launches the same server locally.

## Source Of Truth

- `second_brain.py` - canonical API, CLI, schema, import, sync, protocol, and smoke logic.
- `hapa-node.json` - source-safe node identity, interfaces, environment variables, and publication boundary.
- `docs/DATA_BOUNDARY.md` - source/data split and vault migration gate.
- `hapa_second_brain.db` - live local database. Treat it as durable private state, not source code.
- `public/` - static operator UI loaded by both browser and Electron.
- `wiki_articles/` - generated and curated Second Brain articles surfaced through `/api/articles`.
- `README.md` - human quickstart and API examples.
- `docs/HAPA_PROTOCOL_PARITY.md` - current protocol-standard parity matrix.
- `docs/API.md` - loopback HTTP contract.
- `docs/CLI.md` - scriptable command contract.
- `desktop/main.cjs` and `desktop/preload.cjs` - Electron desktop wrapper.

## Safe Edit Boundaries

- Prefer additive changes to protocol surfaces, payloads, and docs before reshaping the monolithic app.
- Do not delete or rebuild `hapa_second_brain.db` unless the user explicitly asks for a rebuild.
- Keep the server bound to `127.0.0.1` by default. Do not expose private Second Brain data on a public interface.
- Keep secrets out of frontend state, docs, examples, and smoke output.
- Keep DBs, WAL/SHM files, `wiki_articles/`, `lora_training/`, `tmp/`, and generated media out of public source. The runtime supports `HAPA_SECOND_BRAIN_DB`, `HAPA_SECOND_BRAIN_DATA_ROOT`, `HAPA_SECOND_BRAIN_ARTICLE_ROOT`, and `HAPA_SECOND_BRAIN_LORA_ROOT` for vault-backed data roots.
- For query/write features, preserve provenance fields, source IDs, actor IDs, run IDs, and explicit status/error payloads.
- Use `--dry-run` for validation commands where practical. Live sync/import commands may write many rows.

## Verification Gates

Run the fast local gates after code changes:

```bash
npm run check
python3 second_brain.py health --deep
python3 second_brain.py capabilities
python3 second_brain.py smoke --dry-run
```

For desktop changes, also launch:

```bash
npm start
```

## Hapa Protocol Expectations

- Health is available at `/health`, `/api/health`, and `python3 second_brain.py health`.
- Capabilities are available at `/capabilities`, `/api/capabilities`, and `python3 second_brain.py capabilities`.
- Smoke output uses `ok`, `run_id`, `steps_results[]`, `tasks[]`, `downloads[]`, `duration_seconds`, `error`, and `provenance`.
- Human UI and agent API/CLI surfaces should remain equivalent for core retrieval, provenance, node capability, sync, media queue, and LoRA workflows.
- Important new flows should refresh the wiki/Second Brain protocol articles and record lineage through agent notes, sharpening feedback, or timeline events.

## Source onboarding and publication

- Identify the canonical source checkout before registering or publishing a project. Record the exact source reference, owner and verification scope. A GitHub mirror, an indexed article and a native source registration are separate evidence.
- Keep local runtime and corpus custody with the owner. Publish reviewed source, documentation and approved fixtures only. Exclude private payloads, generated search projections, database sidecars and credentials.
- Use the registration or indexing interface documented by the owning installation. When it provides a dry run, review the proposed writes and verify the exact source after applying them. Use a scoped operation for a project or document change. A corpus refresh has separate scope.
- Treat this public checkout as the source and documentation it actually contains. Check a feature’s presence and verification evidence before citing a local owner capability as available here.

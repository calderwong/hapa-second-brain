# Hapa Second Brain API

Default base URL:

```text
http://127.0.0.1:8788
```

## Protocol

```bash
curl http://127.0.0.1:8788/api/health
curl http://127.0.0.1:8788/api/capabilities
curl 'http://127.0.0.1:8788/api/smoke?dry_run=1'
```

```python
import urllib.request, json

with urllib.request.urlopen("http://127.0.0.1:8788/api/context?q=AI%20agents") as response:
    payload = json.load(response)
print(payload["agent_brief"]["summary"])
```

```js
const response = await fetch("http://127.0.0.1:8788/api/context?q=AI%20agents");
const payload = await response.json();
console.log(payload.agent_brief.summary);
```

## Core Reads

- `GET /api/stats`
- `GET /api/context?q=&mode=hybrid|keyword|semantic|graph&source_system=&medium=&limit=`
- `GET /api/search/hybrid?q=&mode=hybrid|keyword|semantic|graph&source_system=&medium=&limit=`
- `GET /api/items?q=&source_system=&medium=&kind=&limit=`
- `GET /api/items/{item_id}`
- `GET /api/articles`
- `GET /api/articles/{slug}`
- `GET /api/claims?q=&source_system=&limit=`

## Protocol And Provenance

- `GET /api/attribution/profile`
- `GET /api/actors`
- `GET /api/timeline`
- `GET /api/turns`
- `GET /api/turn-lineage`
- `GET /api/grouping-refresh?q=&grouping_id=&limit=`
- `POST /api/grouping-refresh/recompute`
- `POST /api/grouping-refresh/auto-run`
- `GET /api/sharpening/runs`
- `POST /api/sharpening/feedback`
- `POST /api/agent/notes`

## Node Operations

- `GET /api/node-space`
- `POST /api/node-space/telemetry`
- `GET /api/node-capability-skills`
- `POST /api/node-capability-skills/refresh-assets`
- `GET /api/agents`
- `POST /api/agents/refresh`
- `GET /api/capability-bridges`
- `POST /api/capability-bridges/refresh`

## Sync And Production

- `GET /api/sync/status?check=1`
- `POST /api/sync/check`
- `POST /api/sync/refresh`
- `GET /api/production-dashboard?limit=`
- `GET /api/media-queue`
- `GET /api/lora-training`
- `GET /api/provider-costs`
- `GET /api/card-rates`

# Hapa Second Brain

[Interface coverage and verification](docs/FEATURE_PARITY.md)

Local-first knowledge database and operator UI for YouTube history/transcripts, reading/listening history, and Prime Video watch history.

## Hapa Ecosystem Context

<p>
  <img src="docs/assets/hapa-ecosystem-context/overview.jpg" alt="Hapa ecosystem context visual showing modular nodes, human and AI-agent interfaces, Hapa Cards, avatar-agents, Second Brain, and wiki enrichment loop" width="100%">
</p>

Hapa is built as a constellation of modular nodes. Each node owns a focused capability, but participates in a shared protocol for provenance, handoff, cards, memory, and operations.

Every node is designed for both human operators and AI agents. The target contract is three surfaces: a UI for direct human review/control, an API for node-to-node and agent calls, and a CLI for scripted runs, audits, and handoffs. Individual repos may be at different maturity levels, but the public contract is that humans and agents can inspect, operate, and verify the node.

Hapa nodes power AI agents and avatar-agents that build new nodes and enhance existing ones. As work moves through the ecosystem, it is mined for utility, wisdom, and repeatable logic, then distilled into Hapa Cards: portable packets of skills, context, memories, and operational patterns.

Humans and AIs use Hapa Cards to discuss, ideate, prototype, and deploy increasingly complex workflows through a playable, card-collecting mechanic. Collaboration history, skills, work artifacts, and canonical decisions are stored in [hapa-second-brain](https://github.com/calderwong/hapa-second-brain), enriched into [Hapa Worldbuilding Wiki](https://github.com/calderwong/hapa-worldbuilding-wiki) entries, and converted back into cards. Avatar-agents can also be combined or specialized into purpose-built identities with their own storage, lore, canon, card decks, skills, and protocols.

## Checkout status and limits

This is a retained prototype source checkout of Second Brain. Its feature lists,
May 2026 counts and port examples describe the recorded implementation and
historical passes, not today's private corpus, service availability or a newer
owner's security contract. Preserve source data and native ownership; do not
rebuild or import merely to make an old checkout look populated.

Use the [documentation index](docs/INDEX.md) for this checkout's interfaces,
data boundary, command-root guidance and parity caveats.

## What It Built

- `hapa_second_brain.db`: unified SQLite store.
- `content_items`: durable objects such as YouTube videos, books, audiobooks, movies, and shows.
- `hapa_wiki` / `hapa_wiki_page`: authored/curated wiki pages.
- `hapa_artifacts` / `hapa_source_artifact`: source material the wiki builds from.
- `hapa_cards` / `hapa_card`: card-shaped concepts, protocols, identities, and game/worldbuilding primitives.
- `exposures`: Calder's personal encounters: watched, read, listened, owned, acquired, shelved.
- `content_texts` and `content_chunks`: descriptions and transcript chunks with full-text search.
- `topics`, `item_topics`, `entities`, `item_entities`, and `edges`: graph structures for many relationships.
- `topic_groups` and `topic_group_members`: landing-page groupings that roll raw tags/topics into top-level categories with GPT Image hero assets and thumbnails.
- `grouping_refresh_registry`: source lineage, last refresh time, auto/manual cadence, next refresh, and manual refresh instructions for derived grouping surfaces.
- `kanban_project_id` and `kanban_url` on node/capability payloads: direct ingress from Second Brain node views back to the owning Overwatch Kanban board when a board exists.
- `wiki_articles`: initial synthesis pages about cross-media knowledge patterns.
- `Production` UI/API dashboard: live media-created, card-rate, known-cost, unresolved-cost, queue, and runtime telemetry.
- `search_rank_features`: per-item/per-chunk/per-article rank signals for faster personal relevance scoring.
- `semantic_terms`: sparse semantic term index for hybrid retrieval without requiring a vector server.
- `chunk_summaries` and `knowledge_claims`: compact evidence summaries and extracted source claims.
- `hapa_song_library`, `spotify`, and `youtube_music`: music taste sources from the Hapa/Suno registry, local Spotify/GLITF taste artifact, and YouTube Music playlist exports.
- `taste_profile_terms`, `taste_profile_evidence`, and `taste_profile_axes`: the "What You're Into" abstraction layer across music, reading, watching, YouTube, wiki, cards, and artifacts.
- `enrichment_jobs`: queued work for future agents: dense embeddings, item summaries, and topic extraction.
- `agent_notes`, `agent_runs`, and `embeddings`: extension points for later agents to improve the system.
- `agent_context_items`, `knowledge_provenance`, `topic_overview`, `search_ready_items`, and `claim_overview`: agent-friendly SQL views.

## Prerequisites and local setup

Use Python 3 with SQLite support for the CLI and loopback service. The
[`package.json`](package.json) dependencies are for the optional Electron
shell. Reading the source guides requires neither environment.

Before running an owner command, resolve the existing configured database and
article roots using the [data boundary](docs/DATA_BOUNDARY.md). Public source
clones omit the private corpus. Starting the server or running a legacy CLI
command may initialize an empty database if the intended file is missing.
Confirm the owner and existing path before startup, import or rebuild.

The Python entry point in this checkout is [`second_brain.py`](second_brain.py).
Commands below using the `hapa_second_brain/` prefix assume execution from the
parent of a checkout with that directory name. From this repository root,
omit that prefix.

## Run The App

```bash
python3 hapa_second_brain/second_brain.py serve --host 127.0.0.1 --port 8788
```

Open:

```text
http://127.0.0.1:8788
```

## Data Boundary

The source tree is now configured to stay GitHub-light while durable memory data stays private. By default the app still reads the local `hapa_second_brain.db`, but the runtime also supports vault-backed paths:

```bash
export HAPA_SECOND_BRAIN_DATA_ROOT="$HAPA_VAULT_ROOT/databases/second-brain"
export HAPA_SECOND_BRAIN_DB="$HAPA_SECOND_BRAIN_DATA_ROOT/live/hapa_second_brain.db"
export HAPA_SECOND_BRAIN_ARTICLE_ROOT="$HAPA_VAULT_ROOT/collections/second-brain/articles"
export HAPA_SECOND_BRAIN_LORA_ROOT="$HAPA_VAULT_ROOT/collections/second-brain/lora-training"
```

See `docs/DATA_BOUNDARY.md` and `hapa-node.json` before moving DBs, generated articles, or LoRA datasets. Do not publish live DBs, WAL/SHM files, generated article exports, LoRA datasets, `tmp/`, or `public/generated/`.

## Desktop App

This project now has an Electron desktop shell that starts the same local Python server and loads the existing operator UI.

```bash
cd hapa_second_brain
npm install
npm start
```

The source launcher is:

```bash
./launch_hapa_second_brain_desktop.command
```

To refresh the Desktop launcher:

```bash
./scripts/create_desktop_launcher.sh
```

That creates:

```text
~/Desktop/Launch Hapa Second Brain.command
```

## CLI

```bash
python3 hapa_second_brain/second_brain.py health --deep
python3 hapa_second_brain/second_brain.py capabilities
python3 hapa_second_brain/second_brain.py smoke --dry-run
python3 hapa_second_brain/second_brain.py stats
python3 hapa_second_brain/second_brain.py search "AI agents" --mode hybrid
python3 hapa_second_brain/second_brain.py context "fantasy systems" --mode semantic
python3 hapa_second_brain/second_brain.py article hapa-second-brain-orientation
python3 hapa_second_brain/second_brain.py index-v2
python3 hapa_second_brain/second_brain.py import-music
python3 hapa_second_brain/second_brain.py taste
python3 hapa_second_brain/second_brain.py refresh-topic-groups
python3 hapa_second_brain/second_brain.py topic-groups --slug hapa-worldbuilding-lore
python3 hapa_second_brain/second_brain.py sync-status --check
python3 hapa_second_brain/second_brain.py grouping-refresh
python3 hapa_second_brain/second_brain.py refresh-grouping-registry
python3 hapa_second_brain/second_brain.py auto-refresh-groups --dry-run
python3 hapa_second_brain/second_brain.py listen-sync --interval 600
python3 hapa_second_brain/second_brain.py install-hermes-profile-protocol
python3 hapa_second_brain/second_brain.py refresh-agents
python3 hapa_second_brain/second_brain.py install-provider-cost-survey
python3 hapa_second_brain/second_brain.py provider-costs --hosted --task video --limit 5
python3 hapa_second_brain/second_brain.py install-card-rates-ledger
python3 hapa_second_brain/second_brain.py card-rates --status unknown-rate --limit 5
python3 hapa_second_brain/second_brain.py production-dashboard --limit 20
```

`listen-sync` is intentionally listener-safe. It fingerprints watched sources quickly and marks noisy live session stores, such as active Codex/Hermes sessions, without constantly launching deep imports. Use explicit commands for heavier enrichment:

```bash
python3 hapa_second_brain/second_brain.py import-ai-chats
python3 hapa_second_brain/second_brain.py import-music
python3 hapa_second_brain/second_brain.py refresh-skills
python3 hapa_second_brain/second_brain.py refresh-turn-skills --max-skills-per-turn 4
python3 hapa_second_brain/second_brain.py refresh-ecosystem-map
python3 hapa_second_brain/second_brain.py refresh-turn-lineage --limit 6106 --wisdom-limit 160
python3 hapa_second_brain/second_brain.py refresh-capability-bridges
python3 hapa_second_brain/second_brain.py refresh-grouping-registry
python3 hapa_second_brain/second_brain.py sync-ecosystem --full
```

## API

- `GET /api/health`
- `GET /api/capabilities`
- `GET /api/smoke?dry_run=1`
- `GET /api/stats`
- `GET /api/items?q=&source_system=&medium=&kind=&limit=`
- `GET /api/items/{item_id}`
- `GET /api/search/hybrid?q=&mode=hybrid|keyword|semantic|graph&source_system=&medium=&limit=`
- `GET /api/context?q=&mode=hybrid|keyword|semantic|graph&source_system=&medium=&limit=`
- `GET /api/actors?q=&group=creator|author|agent|maintainer|human|avatar|system&role=&source_system=&limit=`
- `GET /api/taste-profile?limit=`
- `GET /api/claims?q=&source_system=&limit=`
- `GET /api/enrichment/jobs`
- `GET /api/topics`
- `GET /api/topic-groups`
- `GET /api/topic-groups/{slug}`
- `POST /api/topic-groups/refresh`
- `GET /api/grouping-refresh?q=&grouping_id=&limit=`
- `POST /api/grouping-refresh/recompute`
- `GET /api/sync/status?check=1`
- `POST /api/sync/refresh`
- `POST /api/sync/check`
- `GET /api/agents`
- `GET /api/capability-bridges`
- `GET /api/provider-costs?provider=&model=&task=&query=&local=1&hosted=1&limit=`
- `GET /api/provider-costs/rows?provider=&model=&task=&query=&local=1&hosted=1&limit=`
- `GET /api/card-rates?provider=&model=&task=&status=&query=&card_id=&limit=`
- `GET /api/card-rates/summary`
- `GET /api/node-capability-skills?limit=` includes `kanban_project_id` and `kanban_url` on board-owned node/capability records.
- `GET /api/production-dashboard?limit=` includes production totals plus `cost.savings` for local image records, inferred local runtime, and avoided-cost comparisons against Imagen, fal Flux, and Veo replacement scenarios.
- `GET /api/articles`
- `GET /api/articles/{slug}`
- `POST /api/agent/notes`

Agent note body:

```json
{
  "target_type": "item",
  "target_id": "youtube:VIDEO_ID",
  "agent_name": "agent-name",
  "note_type": "observation",
  "body_md": "What the agent learned, with provenance.",
  "confidence": 0.72,
  "provenance": {"source": "api/context"}
}
```

## Rebuild

```bash
python3 hapa_second_brain/second_brain.py build
```

To refresh only the search/rank/claim layer after agents add notes or source data changes:

```bash
python3 hapa_second_brain/second_brain.py index-v2
```

The current build imports:

- YouTube DB: `hapa-local://desktop/Hapa_Worldbuilding_Wiki/Raw/YouTube/youtube-watch-history-v2.sqlite`
- Reading/listening DB: `reading_listening_inventory.db`
- Prime Video DB: `amazon_prime_inventory.db`
- Hapa song registry: `hapa-local://desktop/Hapa_Worldbuilding_Wiki/Raw/Suno Library/hapa_song_registry.json`
- Hapa music index: `hapa-local://desktop/Hapa_Worldbuilding_Wiki/Raw/Music/hapa-music-page-index.json`
- YouTube Music playlist export: `hapa-local://desktop/hapa-artifacts/Takeout/YouTube and YouTube Music/playlists`
- Spotify taste artifact: local `bootLoadSpotify.txt.html` NotebookLM exports. A raw Spotify track-row export was not present in the scanned workspace.

## Agent Model

For a question like "what does Calder know about AI agents?":

1. Call `/api/context?q=AI%20agents`.
2. Use `what_i_know` as topic-level orientation.
3. Use `how_i_know_it` as source-item evidence.
4. Use `where_i_know_it_from` for transcript/description snippets.
5. Use `wiki_maps` for synthesized articles.
6. Add improvements through `POST /api/agent/notes`.

## Hapa Protocol Standard

The app follows the local Hapa node minimum: `README.md`, `AGENTS.md`, docs, loopback health, capabilities, CLI parity, and deterministic smoke output.

```bash
python3 hapa_second_brain/second_brain.py smoke --dry-run
curl http://127.0.0.1:8788/api/capabilities
```

Supporting docs:

- `AGENTS.md`
- `docs/HAPA_PROTOCOL_PARITY.md`
- `docs/API.md`
- `docs/CLI.md`
- `docs/AI_CHAT_TURN_MINING.md`
- `docs/GROUPING_REFRESH_PROVENANCE.md`
- `docs/GROUPING_AUTO_REFRESH_PLAN.md`

## AI Chat Turn Mining

Codex, Grok, ChatGPT, NotebookLM, Gemini, Antigravity, Windsurf, and Hermes conversations can be mined into raw AI chat rows, Hapa turns, Hapa Turn Cards, attribution, and turn search.

```bash
python3 hapa_second_brain/second_brain.py import-ai-chats
python3 hapa_second_brain/second_brain.py turn-sources --platform codex --limit 20
python3 hapa_second_brain/second_brain.py turns --platform grok --limit 10
```

Operational notes, source paths, and the May 29, 2026 Codex/Grok review are in `docs/AI_CHAT_TURN_MINING.md`.

For a full turn-card lore pass after import, run the sharpen/enrich/connect/consolidate sequence in `docs/AI_CHAT_TURN_MINING.md`. The May 30, 2026 local pass covered 6,106 AI turns and 6,106 Hapa Turn Cards, produced 409 turn-skill clusters and 23,734 examples, attached 390 clusters to existing master skills, left 19 as incremental turn-skill cards, and rebuilt 16,374 capability bridge connections.

## Hermes Profiles

Hermes is represented as a base agent plus three profile agents: Conviction, Love, and Truth. The profile protocol is installed as wiki article `hermes-profile-protocol-love-truth-conviction` and as four generated Hapa protocol cards under `Generated/HermesProfiles/*`.

Use `GET /api/agents?q=Hermes` or:

```bash
python3 hapa_second_brain/second_brain.py agents --query Hermes
```

Agents should name which profile they are invoking, why they are invoking it, what objective it should sharpen, and what downstream Hapa node/card/wiki/result changed because of it.

## Related Hapa nodes

- [Hapa Worldbuilding Wiki](https://github.com/calderwong/hapa-worldbuilding-wiki) — Canon destination and source graph for promoted knowledge, pages, cards, and provenance.
- [Hapa Lance Node](https://github.com/calderwong/hapa-lance-node) — Index/projection layer for chunks, embeddings, and multimodal source records.
- [Hapa Lore Node](https://github.com/calderwong/hapa-lore-node) — Chronicle/search node for turning learned context into searchable operator memory.
- [Hapa Overwatch Kanban](https://github.com/calderwong/hapa-overwatch-kanban) — Board engine receiving Second Brain node/capability ingress links.
- [Hermes](https://github.com/calderwong/hermes) — Agent desktop that can use Second Brain context and profiles.
- [Overwatch](https://github.com/calderwong/overwatch) — Operations spine for custody, sync status, and source-boundary review.

<!-- HAPA_NODE_ATLAS_DEMO:START -->
## See It In Action

<a href="https://calderwong.github.io/hapa-node-atlas/">
  <img src="https://calderwong.github.io/hapa-node-atlas/assets/atalas-hero-loop-poster.jpg" alt="Hapa Node Atlas live demo" width="360">
</a>

[Open the Hapa Node Atlas demo](https://calderwong.github.io/hapa-node-atlas/)
<!-- HAPA_NODE_ATLAS_DEMO:END -->

## Source identity

This repository is a separate source edition. The native checkout uses [hapa-second-brain-node](https://github.com/calderwong/hapa-second-brain-node) as its GitHub source destination. Both editions use the same `hapa-second-brain` project ID. Keep one native registration for that owner. Inspect the exact revision before using a tool from another edition. Private memory, databases and credentials remain in local custody.

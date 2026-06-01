# AI Chat Turn Mining

This node mines exported AI conversations into raw source rows, paired Hapa turns, Hapa Turn Cards, attribution records, and targeted FTS rows.

## Source Paths

- Codex Desktop rollouts: `/Users/calderwong/.codex/sessions/**/rollout-*.jsonl`
- Codex session index: `/Users/calderwong/.codex/session_index.jsonl`
- Codex state DB: `/Users/calderwong/.codex/state_5.sqlite`
- Grok DOM captures: `/Users/calderwong/Desktop/hapa-artifacts/grok-exports/grok-*.json`
- Grok CLI sessions: `/Users/calderwong/.grok/sessions/**/chat_history.jsonl`
- Grok CLI event timestamps: `/Users/calderwong/.grok/sessions/**/events.jsonl`

`listen-sync` is intentionally lightweight and does not deep-import live AI chat histories. Run explicit turn-mining commands when new sessions or captures should become Hapa Turn Cards.

## Commands

```bash
python3 second_brain.py import-ai-chats
python3 second_brain.py turn-sources --platform codex --limit 20
python3 second_brain.py turn-sources --platform grok --limit 20
python3 second_brain.py turns --platform codex --query "Hapa" --limit 10
python3 second_brain.py turns --platform grok --limit 10
python3 second_brain.py turn-profile --limit 5
```

`import-ai-chats` is idempotent, but it is currently a full-scope importer. On a large local DB it may reprocess older large Codex rollout files before reaching newer sessions, then refresh AI turn search. Prefer running it when there is enough time for a broad refresh.

## May 29, 2026 Review

On May 30, 2026, the environment review found six Codex rollout files under `/Users/calderwong/.codex/sessions/2026/05/29` that were not yet represented as `codex_rollout_jsonl` sources. Two May 28 rollout files had also changed on May 29 and were refreshed.

Targeted import result:

- Codex files refreshed: 8
- Codex messages normalized: 4,193
- Codex turns and Hapa Turn Cards created/refreshed: 36
- Codex assets attached: 1
- Targeted Codex FTS rows refreshed: 36
- Grok DOM captures visible locally: 1
- Grok messages normalized: 60
- Grok turns and Hapa Turn Cards refreshed: 30

Post-review totals:

- Codex rollout sources: 44
- Codex turns: 700
- Grok sources: 1
- Grok turns: 30
- Hapa Turn Cards: 6,087
- AI turn FTS rows: 5,950

No May 29 Grok capture file was present under `grok-exports`; the only visible Grok capture was captured at `2026-05-27T18:58:13.237+00:00`. To mine additional Grok conversations, first save a read-only Grok DOM capture JSON into the Grok export directory, then run `import-ai-chats` or a targeted refresh.

## Grok CLI

The miner also reads local Grok CLI state from `~/.grok`. Grok CLI import keeps the platform as `grok` and distinguishes CLI evidence with source types:

- `grok_cli_active_sessions_json`
- `grok_cli_chat_history_jsonl`

Exact Calder prompts are extracted from `<user_query>...</user_query>` rows in `chat_history.jsonl`. Assistant messages, tool calls, tool results, and reasoning summaries become the response trail. `events.jsonl` supplies turn start/end timestamps. Generated media paths recorded in tool results are attached as `ai_chat_assets` when the files still exist.

## Sharpen, Enrich, Connect, Consolidate

After new AI conversations are imported, run the sharpen/enrich/connect/consolidate stack to push turn-card lore back into skill cards, node skills, agents, lineage, wisdom cards, and capability bridges.

```bash
python3 second_brain.py refresh-skills
python3 second_brain.py refresh-turn-skills --max-skills-per-turn 4
python3 second_brain.py refresh-topic-map
python3 second_brain.py refresh-ecosystem-map
python3 second_brain.py refresh-node-skills
python3 second_brain.py refresh-agents
python3 second_brain.py refresh-turn-skills --max-skills-per-turn 4
python3 second_brain.py refresh-topic-map
python3 second_brain.py refresh-turn-lineage --limit 6106 --wisdom-limit 160
python3 second_brain.py refresh-capability-bridges
```

`refresh-skills` appends turn evidence to existing master skills through `skill_evidence` when the turn matches known skill rules. `refresh-turn-skills` creates the more granular turn-skill cards in `turn_skill_clusters`, `turn_skill_examples`, and `turn_skill_links`. Similar clusters keep `source_skill_id` and act as lore/examples for the existing skill card; unmatched clusters remain as incremental turn-skill cards so agents can reuse them without polluting the canonical master skill inventory.

May 30, 2026 local review totals after the wide pass:

- AI turns and Hapa Turn Cards: 6,106 each
- Turn-skill clusters: 409
- Turn-skill examples: 23,734
- Turn-skill links: 13,352
- Turns covered by turn-skill examples: 6,106
- Clusters attached to existing master skills: 390
- Incremental turn-skill clusters: 19
- Turn learning links: 85,709
- Turn result links: 42,765
- Turn wisdom cards: 160
- Capability bridge connections: 16,374
- Master skills: 55
- Skill evidence rows: 1,202,118, including 66,847 from AI chat turns

Platform turn-skill coverage after this pass:

- ChatGPT: 3,460 turns, 13,741 examples
- NotebookLM: 1,037 turns, 4,105 examples
- Codex: 700 turns, 2,797 examples
- Hermes: 496 turns, 1,444 examples
- Windsurf: 362 turns, 1,445 examples
- Grok: 49 turns, 194 examples
- Antigravity: 2 turns, 8 examples

High-signal incremental clusters included code debugging, general knowledge application, music media, image generation, design, wiki curation, creative writing, data ingestion, Hapa lore, and technical architecture. Treat these as candidate skills until repeated usage or human review promotes them into the master skill rules.

## Verification

After a turn-mining run, use:

```bash
python3 -m py_compile second_brain.py
node --check public/app.js
python3 second_brain.py turn-profile --limit 5
sqlite3 hapa_second_brain.db "PRAGMA quick_check;"
```

`PRAGMA quick_check` returned `ok` after the May 30 targeted review.

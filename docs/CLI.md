# Hapa Second Brain CLI

Run commands from the project root:

```bash
cd /Users/calderwong/Documents/Codex/2026-05-25/can-you-grab-my-1-amazon/hapa_second_brain
```

## Protocol Commands

```bash
python3 second_brain.py health --deep
python3 second_brain.py capabilities
python3 second_brain.py smoke --dry-run
```

## Desktop And Server

```bash
npm start
python3 second_brain.py serve --host 127.0.0.1 --port 8788
```

## Retrieval

```bash
python3 second_brain.py stats
python3 second_brain.py search "AI agents" --mode hybrid
python3 second_brain.py context "fantasy systems" --mode semantic
python3 second_brain.py article hapa-second-brain-orientation
```

## Refresh And Sync

```bash
python3 second_brain.py index-v2
python3 second_brain.py sync-status --check
python3 second_brain.py listen-sync --interval 600
python3 second_brain.py sync-ecosystem --full
python3 second_brain.py refresh-profiles
python3 second_brain.py grouping-refresh
python3 second_brain.py refresh-grouping-registry
python3 second_brain.py auto-refresh-groups --dry-run
python3 second_brain.py auto-refresh-groups --include-heavy
```

`grouping-refresh` reports where grouping surfaces came from, their last refresh time, auto/manual status, cadence or next refresh, and the refresh command/API. `refresh-grouping-registry` recomputes those rows and updates the wiki protocol article. `auto-refresh-groups` evaluates source signatures, dependencies, cooldowns, and heavy-run inclusion before invoking the converted grouping refreshes.

## AI Chat Turn Mining

```bash
python3 second_brain.py import-ai-chats
python3 second_brain.py turn-sources --platform codex --limit 20
python3 second_brain.py turn-sources --platform grok --limit 20
python3 second_brain.py turns --platform codex --query "Hapa" --limit 10
python3 second_brain.py turn-profile --limit 5
```

`import-ai-chats` is full-scope and can take a while on this multi-GB database because it may reprocess older Codex rollout files before the newest sessions. It includes Grok DOM captures and Grok CLI sessions from `~/.grok/sessions`. See `docs/AI_CHAT_TURN_MINING.md` for source paths, May 29, 2026 review notes, and verification commands.

## Turn Skill Consolidation

```bash
python3 second_brain.py refresh-skills
python3 second_brain.py refresh-turn-skills --max-skills-per-turn 4
python3 second_brain.py refresh-topic-map
python3 second_brain.py refresh-turn-lineage --limit 6106 --wisdom-limit 160
python3 second_brain.py refresh-capability-bridges
python3 second_brain.py turn-skills --query "schema"
python3 second_brain.py turn-lineage --query "second brain" --limit 5
python3 second_brain.py turn-wisdom-cards --limit 5
```

Use this after imports when the goal is to sharpen/enrich/connect/consolidate all turns. Existing master skills receive additional turn evidence through `skill_evidence`; similar repeated asks become linked turn-skill clusters; unmatched repeated asks remain as incremental turn-skill cards for later review.

## Capability Maps

```bash
python3 second_brain.py agents --query Hermes
python3 second_brain.py node-capability-skills --query "video"
python3 second_brain.py capability-bridges --query "Codex"
python3 second_brain.py node-space
```

Commands return JSON unless the existing command is explicitly text-oriented, such as `article` and `turn-response`.

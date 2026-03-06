# Memory Architecture

## Metadata
- id: `mem-arch-root`
- entity: `root-memory-system`
- scope: `global`
- priority: `high`
- confidence: `confirmed`
- related_log: `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md`
- supersedes: none

## Design
- `SOUL.md` is the highest user-controlled baseline.
- `PREFERENCE.md` is the unique mutable user-preference file.
- `AGENTS.md` defines how memory is loaded and maintained.
- `MEMORY.md` is an index, not a dump.
- Long-term memory is split into event- or topic-focused flashbacks under `Memeries/FLASHBACK/`.
- Fuller context is stored in dated logs under `Memeries/LOGS/`.

## Operating Rule
- Retrieve memory through the index first.
- Auto-retrieve only flashbacks that match the active task.
- Open logs only after a related flashback is selected and deeper chronology is needed.
- When logging current context, also distill it into a flashback and index it.

## Updated
- 2026-03-07

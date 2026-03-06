# Root Memory System Refactor - 2026-03-07

## Metadata
- id: `evt-root-memory-refactor-2026-03-07`
- type: `event`
- entity: `root-memory-system`
- scope: `global`
- priority: `high`
- confidence: `confirmed`
- related_log: `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md`
- supersedes: none

## Summary
- The root memory system was redesigned around four roles:
- `SOUL.md` for the AI's stable core principles
- `PREFERENCE.md` for the user's mutable and overwriteable preferences
- `MEMORY.md` as the unique root index
- `Memeries/FLASHBACK` and `Memeries/LOGS` as the two storage layers

## Key Rules
- Automatic contextual retrieval should load only `FLASHBACK`.
- `LOGS` should be opened only after a relevant `FLASHBACK` is selected.
- New session context should be logged in `LOGS` and distilled into an event- or topic-based `FLASHBACK`.
- User preference changes belong in `PREFERENCE.md`, not in duplicated memory fragments.

## Related Log
- `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md`

## Updated
- 2026-03-07

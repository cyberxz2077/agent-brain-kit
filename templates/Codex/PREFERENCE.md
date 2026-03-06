# PREFERENCE

## Durable Preferences
- The user prefers filesystem-based persistent memory over implicit conversational memory.
- The user prefers a single root index file with lightweight entries instead of one ever-growing memory document.
- The user wants all durable memory artifacts stored under `__INSTALL_ROOT__/Memeries/`.
- The user wants `FLASHBACK` and `LOGS` as sibling directories under `__INSTALL_ROOT__/Memeries/`.
- The user wants `LOGS` to store fuller context.
- The user wants `FLASHBACK` to be organized by event or topic and to hold a distilled summary of logged context.
- The user wants automatic contextual retrieval to load only `FLASHBACK`, not `LOGS`.
- The user wants `LOGS` to be opened only after a relevant `FLASHBACK` has been selected.
- The user wants `PREFERENCE.md` to be a unique root-level file, parallel to `SOUL.md`, and to be updated by overwrite rather than accumulated duplication.

## Updated
- 2026-03-07

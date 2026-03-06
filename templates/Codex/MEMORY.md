# MEMORY

## Purpose
- Canonical root index for all durable memory.
- Keep this file small.
- Store summaries and pointers here; store bodies in flashbacks.
- Do not store user preferences here; `PREFERENCE.md` is the unique preference file.

## Load Order
- Read `SOUL.md` first.
- Read `PREFERENCE.md` second.
- Read this index third.
- Load only the flashbacks that clearly match the current task.
- Load logs only after a related flashback is selected and deeper context is needed.

## Index Schema
| Field | Meaning |
|---|---|
| `id` | Stable unique identifier |
| `topic` | Human-readable memory title |
| `path` | Flashback file path |
| `kind` | `event` or `topic` |
| `entity` | Main person, repo, project, or object the memory is about |
| `scope` | Where the memory applies: `global`, `user`, or project-specific scope |
| `priority` | Relative importance: `high`, `medium`, `low` |
| `confidence` | Reliability: `confirmed`, `user-stated`, `inferred`, `tentative` |
| `trigger` | When this memory should be considered |
| `related_log` | Matching log file for deeper chronology |
| `supersedes` | Older memory IDs replaced by this one, if any |
| `updated` | Last updated date |

## Indexed Flashbacks
| ID | Topic | Path | Kind | Entity | Scope | Priority | Confidence | Trigger / Use When | Related Log | Supersedes | Updated |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `mem-arch-root` | Memory architecture | `__INSTALL_ROOT__/Memeries/FLASHBACK/memory-architecture.md` | topic | `root-memory-system` | `global` | `high` | `confirmed` | Task touches memory loading, retrieval, promotion, indexing, or logging | `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md` | - | 2026-03-07 |
| `evt-root-memory-refactor-2026-03-07` | Root memory system refactor | `__INSTALL_ROOT__/Memeries/FLASHBACK/2026-03-07-root-memory-refactor.md` | event | `root-memory-system` | `global` | `high` | `confirmed` | Need the summarized context for the redesign into `PREFERENCE` + `MEMORY` + `FLASHBACK` + `LOGS` | `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md` | - | 2026-03-07 |

## Active Logs
| Date | Path | Use When |
|---|---|---|
| `2026-03-07` | `__INSTALL_ROOT__/Memeries/LOGS/2026-03-07.md` | Only after selecting a related flashback and needing fuller chronology |

## Promotion Rules
- Promote only stable, reusable, cross-session information into flashbacks.
- Keep one flashback per topic when possible.
- Update existing flashbacks before creating duplicates.

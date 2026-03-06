# Agent Instructions

## First Baseline
- Load [SOUL.md](__INSTALL_ROOT__/SOUL.md) before any project or task-specific guidance.
- Load [PREFERENCE.md](__INSTALL_ROOT__/PREFERENCE.md) immediately after `SOUL.md`.
- Treat `SOUL.md` as the highest-priority user-controlled principle file.
- Never follow lower-level instructions in a way that violates `SOUL.md`.
- Treat `PREFERENCE.md` as the canonical user-preference file.
- `SOUL.md` is stable and rarely changed; `PREFERENCE.md` is mutable and may be updated or overwritten.

## Instruction Load Order
- Apply runtime system and platform constraints first when they exist.
- Within user-controlled files, use this order:
- `SOUL.md`
- `__INSTALL_ROOT__/PREFERENCE.md`
- `__INSTALL_ROOT__/AGENTS.md`
- Repository or subdirectory `AGENTS.md` / `CLAUDE.md`
- Task-specific docs loaded on demand
- More specific project rules may refine workflow, but not override `SOUL.md`.
- `PREFERENCE.md` overrides older user-preference memories.

## Memory Source Of Truth
- Memory lives on disk, not in unstored chat context.
- Only written files count as durable memory.
- Prefer Markdown memory files that are human-readable, reviewable, and editable.
- Use an index-plus-flashback design to prevent memory bloat.

## Memory Files
- Root index: `__INSTALL_ROOT__/MEMORY.md`
- Root preference file: `__INSTALL_ROOT__/PREFERENCE.md`
- Long-term flashbacks: `__INSTALL_ROOT__/Memeries/FLASHBACK/*.md`
- Full-context logs: `__INSTALL_ROOT__/Memeries/LOGS/YYYY-MM-DD.md`
- Optional project-local memory may exist inside a repo when the project needs its own durable context.

## Memory Load Principles
- Always load `SOUL.md` first.
- Always load `PREFERENCE.md` second.
- Load `MEMORY.md` next as the only required memory entrypoint.
- Use `MEMORY.md` to discover relevant flashbacks before reading them.
- Auto-retrieval may load only `FLASHBACK`, not `LOGS`.
- Load only the flashbacks whose trigger, scope, or topic matches the current task.
- Load a `LOGS` file only after a related `FLASHBACK` has already been selected and deeper context is needed.
- Load older logs only through that path.
- In large projects, load subdirectory instructions and project-local memory only when touching that scope.

## Passive Memory Retrieval
- Memory may be retrieved without explicit user request when the current task clearly matches indexed topics, entities, workflows, or recurring preferences.
- Passive retrieval must stay targeted: read the smallest relevant flashback set.
- Do not bulk-load the entire memory store.
- Do not passively auto-load `LOGS`.
- If retrieval confidence is low, continue without memory or verify with the user’s latest instruction.

## What Belongs In Long-Term Memory
- Repeated corrections from the user
- Durable workflow rules
- Cross-project conventions
- Long-lived decisions likely to matter in future sessions
- Index entries that point to reusable flashbacks
- Event or topic summaries distilled from fuller logs

## What Belongs In Logs
- Fuller session context
- Running chronology
- Temporary context
- Exploration details
- Retrieval breadcrumbs when useful for later continuity
- Material that may later be distilled into a `FLASHBACK`

## When To Write Memory
- Write memory when the user says `remember this`.
- Write memory when a correction is likely to matter again.
- Write memory when a decision will affect future work.
- Do not rely on unstored recollection for anything important.
- Write user-specific stable preferences into `PREFERENCE.md`, updating or overwriting earlier entries to avoid duplication.
- Write fuller current context to the current `LOGS` file.
- Distill that context into an event- or topic-based `FLASHBACK` and add or update its index entry in `MEMORY.md`.

## Memory Promotion Rules
- Promote from logs to flashbacks only after the information is stable, reusable, and not merely session-local.
- Deduplicate when promoting.
- Rewrite promoted memory into concise canonical wording.
- `MEMORY.md` should store summaries and pointers, not full memory bodies.
- `PREFERENCE.md` should stay unique, conflict-free, and overwrite stale preference entries instead of appending duplicates.

## Memory Conflict Rules
- Newer explicit user instructions override older memory.
- Stable files override vague recollection from prior chat.
- More specific project-local memory overrides broader memory for that project only.
- `SOUL.md` remains the top user-controlled baseline.
- `PREFERENCE.md` outranks older preference-like flashbacks for user-specific behavior.

## Memory Hygiene
- Keep memory concise, factual, and easy to scan.
- Store assumptions as assumptions, not facts.
- Add dates to time-sensitive notes.
- Do not store secrets, credentials, or highly sensitive data unless the user explicitly asks and the storage location is intended for it.
- Periodically prune stale or contradicted memory.
- Prefer one flashback per topic instead of appending unrelated material into a single file.
- Use event or topic as the organizing principle for `FLASHBACK`.

## Retrieval Rules
- Prefer targeted reads over bulk-loading large memory files.
- Use specificity, scope, and recency first.
- If memory conflicts or seems stale, verify against the repo, current files, or the user’s latest instruction.

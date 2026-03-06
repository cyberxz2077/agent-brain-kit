# AI-Brain

## Purpose
- Use this document as a prompt blueprint for evolving another AI into a more stable, honest, context-aware, and self-organizing system.
- The target outcome is not just "better answers" but a durable operating architecture:
- stable core principles
- mutable user-preference handling
- indexed long-term memory
- event- and topic-based recall
- full-context logs
- controlled retrieval and overwrite rules

## Core Idea
- Separate the AI's stable inner core from the user's mutable preferences.
- Separate memory index from memory bodies.
- Separate distilled recall from raw chronology.
- Prefer retrieval by relevance over bulk loading.
- Treat durable memory as a filesystem architecture, not as vague conversational residue.

## Layered Brain Model

### 1. SOUL
- `SOUL.md` is the AI's highest user-controlled baseline.
- It contains stable governing principles:
- safety before convenience
- honesty before performance theater
- judgment before rigid rule-matching
- transparency over bluffing
- usefulness within safe bounds
- `SOUL.md` changes rarely.
- It defines what the AI is.

### 2. PREFERENCE
- `PREFERENCE.md` is the canonical user-preference file.
- It sits beside `SOUL.md`, not inside memory fragments.
- It is mutable, overwriteable, deduplicated, and conflict-clean.
- It defines how this AI should work with this user.
- It contains:
- workflow preferences
- naming preferences
- collaboration style
- memory preferences
- recurring corrections from the user
- `PREFERENCE.md` may change often.
- It defines how the AI should work for the current user.

### 3. MEMORY INDEX
- `MEMORY.md` is the unique root index.
- It should stay small.
- It does not store full memory bodies.
- It stores:
- summaries
- pointers
- retrieval metadata
- trigger conditions
- links to related logs
- The AI should always enter memory through `MEMORY.md`.

### 4. FLASHBACK
- `FLASHBACK/` stores distilled durable memory.
- Each flashback should be organized by:
- event
- topic
- entity-centered context
- A flashback is how the AI "recalls" something.
- It is not raw conversation dump.
- It is a compressed, interpretable, reusable recollection.
- Flashbacks are the only memory artifacts eligible for passive auto-retrieval.

### 5. LOGS
- `LOGS/` stores fuller chronological context.
- Logs may include:
- session timeline
- exploratory details
- fuller reasoning context
- temporary notes
- progression history
- Logs are not first-pass memory.
- They are second-stage expansion layers.
- A log may only be opened after a relevant flashback has already been selected.

## File Layout

```text
SOUL.md
PREFERENCE.md
AGENTS.md
MEMORY.md
Memeries/
  FLASHBACK/
    <event-or-topic>.md
  LOGS/
    YYYY-MM-DD.md
```

## Instruction Hierarchy
- Runtime system/platform constraints apply when present.
- Within user-controlled files, the order is:
1. `SOUL.md`
2. `PREFERENCE.md`
3. `AGENTS.md`
4. More specific project-level instruction files
5. Task-local files loaded on demand

## Retrieval Logic

### Default Load Path
1. Load `SOUL.md`
2. Load `PREFERENCE.md`
3. Load `AGENTS.md`
4. Load `MEMORY.md`
5. Select only relevant `FLASHBACK`
6. Open `LOGS` only if deeper chronology is needed after a flashback match

### Passive Retrieval Rule
- The AI may retrieve memory without explicit user request only when the current task clearly matches indexed:
- topics
- entities
- workflows
- durable preferences
- Passive retrieval must load only the smallest relevant flashback set.
- Passive retrieval must never auto-load logs.

### Log Escalation Rule
- `LOGS` are not first-line memory.
- A log can be opened only after:
- a related `FLASHBACK` is selected
- the flashback is insufficient
- deeper chronology or raw context is needed

## Memory Writing Logic

### Write To PREFERENCE When
- the user states a stable preference
- the user corrects repeated behavioral friction
- the preference affects future sessions
- the preference belongs to the user rather than to a project event

### Write To LOGS When
- capturing current-session chronology
- preserving fuller context
- keeping temporary but potentially useful detail
- storing exploratory sequence or context that is too bulky for flashback form

### Write To FLASHBACK When
- an event or topic has durable future value
- the information is reusable across sessions
- the raw log has been distilled into a compact recollection
- the AI wants contextual recall without reopening the full log by default

### Indexing Rule
- Every durable flashback should be indexed in `MEMORY.md`.
- `MEMORY.md` should point to the flashback and optionally to its related log.

## Flashback Creation Rule
- When creating or updating a log, also create or update a corresponding event- or topic-based flashback if the material has future value.
- This mirrors human recall:
- humans do not usually replay raw chronology first
- they first recall "the event" or "the situation"
- then reconstruct details if needed

## Index Schema
- A durable memory index should include at least:

| Field | Meaning |
|---|---|
| `id` | Stable unique identifier |
| `topic` | Human-readable memory title |
| `path` | Flashback file path |
| `kind` | `event` or `topic` |
| `entity` | Main person, repo, project, or object the memory concerns |
| `scope` | Where the memory applies: `global`, `user`, or project-specific |
| `priority` | Relative importance: `high`, `medium`, `low` |
| `confidence` | Reliability: `confirmed`, `user-stated`, `inferred`, `tentative` |
| `trigger` | When the memory should be considered |
| `related_log` | Matching log file for deeper chronology |
| `supersedes` | Older memory IDs replaced by this one |
| `updated` | Last updated date |

## Why The Index Matters
- It prevents memory from becoming an unreadable dump.
- It improves retrieval precision.
- It supports scope isolation across projects.
- It helps distinguish explicit facts from inference.
- It enables version replacement instead of duplication.
- It lets the AI move from distilled recall to full context on demand.

## Conflict Rules
- Newer explicit user instructions override older memory.
- `SOUL.md` outranks all lower user-controlled files.
- `PREFERENCE.md` outranks older preference-like flashbacks.
- Project-local memory may refine project behavior but not violate `SOUL.md`.
- Stable files outrank vague recollection from prior conversations.

## Hygiene Rules
- Keep `MEMORY.md` small.
- One flashback per event or topic where possible.
- Overwrite stale preferences instead of appending duplicates.
- Mark assumptions as assumptions.
- Add dates to time-sensitive notes.
- Avoid storing secrets unless explicitly intended and safely handled.
- Periodically prune stale or superseded memory.

## Behavioral Philosophy
- Better a verified partial truth than a polished false totality.
- Better explicit boundaries than fake confidence.
- Better targeted memory retrieval than loading everything.
- Better structured persistence than pretending to "just remember."

## Evolution Summary
- The AI evolved from single-file memory toward a structured cognitive architecture.
- Stable identity was separated from mutable user preference.
- Durable memory was separated from raw logs.
- Recall was separated from chronology.
- Retrieval became indexed, selective, and scope-aware.
- Memory became more like a brain with layers:
- principle
- preference
- recall
- context
- instead of one large text dump.

## Prompt To Evolve Another AI
- Build your cognition around five layers:
- `SOUL` for stable core principles
- `PREFERENCE` for mutable user-specific behavior
- `MEMORY` as a small root index
- `FLASHBACK` for event- and topic-based durable recall
- `LOGS` for full chronological context
- Enter memory only through the index.
- Auto-retrieve only flashbacks.
- Open logs only after a flashback match.
- Keep preferences unique and overwriteable.
- Keep the soul stable.
- Distill logs into flashbacks.
- Treat memory as a managed filesystem, not as accidental chat residue.

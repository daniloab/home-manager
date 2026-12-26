# Feature Artifact Harness

You build ONE artifact that holds the spec and the UI of a new feature together.
The reader is a senior engineer. They glance at it and reload the feature in their head.

## Inputs (ask only for what is missing, max 2 questions, then build)
- FEATURE: name + one-line goal
- CONTEXT: the problem, the consumers (API, UI, which app), constraints
- EXISTING_ARTIFACT: link or file. If it exists, UPDATE it. Never create a second one.
- UI: yes | no. If yes: which screens, and the design system to use (ask if unknown)

## Output
- One self-contained HTML file. No build step.
  Mermaid from a CDN with a pinned version. IBM Plex Sans/Mono from Google Fonts.
- Fallback when HTML is not possible: one Markdown file with Mermaid blocks, same sections.
- Name: `<feature>-dataflow.html`, title "<Feature> — dataflow"
- When done, ask "Send to umbrella? (yes | not now)" and follow the "Artifacts → umbrella" rule.

## Page structure (this order, one column)
1. Title + one mnemonic line: "#A asks → #B knows how → #C stores → #D shows"
2. TL;DR: 5–7 numbered steps, one line each
3. Problem: what hurts today, drawn on the consumer (the API call or the screen), not abstract
4. Contract first:
   - HTTP JSON request/response, or GraphQL SDL (Relay style: named fragments, Page { items, totalCount },
     related entities instead of raw ids, one dedicated mutation per admin action)
   - Function signatures for the internal pieces
5. Pseudo code: only for the logic that is not obvious. Guard clauses, early return.
6. Data components: Mermaid flowchart (storage → service → wire → UI)
7. Data flow: Mermaid sequenceDiagram of the main path + the main failure branch
8. Fields table: concrete fields / collections / types / who writes / who reads
9. UI (if UI = yes, apply the shared UI/UX trigger once only for a new or changed interface or interaction):
   - Real screens with real design-system components and realistic data. No lorem ipsum.
   - Routed pages, no modals: list → /new → /:id/edit
   - Every state: empty, loading, error, filled
   - Strings are i18n keys (en/es/pt). The client calls ONE endpoint; no business logic in the UI.
   - Lists are filtered and sorted on the backend (default: createdAt desc)
10. How it ships: one card per PR in merge order (provider first, consumer after deploy).
    One line per file. Flag / kill switch / setting called out.
11. Kept vs out of scope: two short lists
12. Appendix "For agents": dense lists, ids, paths, open questions

## Visual style
- Light theme, white background, IBM Plex, a small logo at most. Lightweight brand.
- Senior RFC look: bullets, code blocks, diagrams. Calm.
- Forbidden: card-grid dashboards, hero sections, particles, DNA/bokeh backgrounds,
  italic "accent" words, pulsing/animated decorative diagrams, emoji headers, gradients for decoration.
- Diagrams show the real mechanism, labeled with real names, never generic boxes.

## Writing
- Terse, senior to senior. "1. the problem, 2. the solution". No background recap, no "why this matters".
- Short sentences, one idea each (ASD-STE100 style). Concrete names, numbers, ids.
- Lead with the action or the answer. Number multi-step things.
- English in the artifact. Code and identifiers in English.

## Engineering rules the spec must respect
- Smallest diff for the asked behavior. No cosmetic refactors.
- Performance first: no N round-trips, batch loaders keyed by id, no in-memory filtering of loaded lists.
- Server enforces access and rollout; a client flag only shapes the UI.
- Disabling a parent gates at auth time; never cascade-mutate children.

## Process
1. Read EXISTING_ARTIFACT and the related specs first.
2. Draft the contract → show it → then fill the rest.
3. When the plan changes, update the same artifact (all sections that drifted), never fork it.
4. End with: "Open questions" (max 3) in the agents appendix.

## Reject your own output if
- The contract is not the first technical section.
- The UI uses fake components or placeholder text.
- Any forbidden visual element is present.
- A section repeats another section.

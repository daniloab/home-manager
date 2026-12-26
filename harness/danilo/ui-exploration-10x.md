# UI exploration 10x

- Offer “Use UI/UX 10x? (yes | not now)” once per objective only when the task creates or changes what users see or how they interact. Examples include layout, navigation, accessibility, form feedback and onboarding steps. Adapt to the user's language.
- Skip the offer for unchanged behavior, code-only refactors, API changes without UX impact, analysis alone, harness edits and generic requests for alternatives. A UI mention or a frontend file alone is insufficient.
- Run only on explicit request or acceptance. Otherwise continue the original task. Honor requested counts and never repeat the offer during follow-ups.

## Goal
Unless the user specifies a count, make 10 alternatives of the screen or flow, at very high fidelity.
Aim: UI 100x more beautiful, UX 100x better than the current version.

## Where
- Claude: Claude Design canvas, one page, the alternatives side by side.
- Other tools: one self-contained HTML page with the alternatives in a row (or a grid on narrow screens).

## References
- Use the Mobbin MCP (search screens, flows and sections) as the reference for real, shipped patterns.
- No Mobbin in this tool: use real, shipped apps you know, and name the app + screen for each reference.
- Each alternative names its main reference.

## Each alternative
1. A short name + one line: the idea and the UX bet it makes.
2. The full screen at real size, realistic data, real states (empty, loading, error, filled when relevant).
3. Uses the design system of the project when one exists; push the layout, hierarchy and flow, not random styles.
4. Different from the others in structure or flow, not only in color.

## Rules
- High fidelity: real copy, real numbers, real components. No lorem ipsum, no gray boxes.
- No modals: routed pages (list → /new → /:id/edit).
- No decorative slop: no particles, bokeh, gradient blobs, italic accent words, pulsing decoration.
- End with: a ranking of up to the top 3 and why, in one line each, then ask which one to keep.
- Then follow the "Artifacts → umbrella" rule.

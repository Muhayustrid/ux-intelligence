---
name: ux-intelligence
description: Plan, implement, audit, refactor, and validate user interfaces across product domains and platforms. Use for tasks such as finding information, learning, creating, communicating, or completing a transaction. Review navigation, feedback, error prevention, and accessibility in the context of the actual task. Pair with frontend-design when a task also needs visual direction.
---

# UX Intelligence

Start with the job someone came to do. Discover the audience, vocabulary, device, and constraints from the brief or product. For example, success on a help site may mean finding a trustworthy answer, while success in a drawing app may mean exploring changes and undoing one without losing work. Protect their ability to predict the next action, recognize its result, recover from mistakes, and complete the same job with another input method.

## Establish the baseline

Inspect the affected page, screen, or tool, a comparable screen, shared components and their callers, design tokens, and existing tests or stories. Identify the user, entry point, intended outcome, and the cost of a wrong action. For a small change, this can take one comparison and one acceptance check. If there is no implementation yet, use the brief and target platform. State consequential assumptions. Ask a focused question only when missing information would change a material decision and available evidence cannot resolve it.

Prefer familiar behavior and existing accessible components. Challenge even a local convention when it creates an observable barrier. Preserve product vocabulary and learned shortcuts. Use the smallest change that prevents the error or removes the extra work. When two approaches have meaningful costs, explain who benefits, what they lose, and why you chose one.

Visual direction includes brand, typography, imagery, and composition. Interaction decisions include what a control does, its accessible name, where focus goes, and how users recover. When working with Anthropic’s frontend-design skill, give it the journey, behavior, states, and constraints to preserve. Revisit a visual choice when it obscures an action or its outcome. Either skill can run independently.

## Choose the workflow that fits the request

| Workflow | Action and output |
| --- | --- |
| Plan | Map entry → decision → completion and the most consequential interruption. Group information around what users need to decide. Name destinations, actions, reusable patterns, likely failure points, and observable acceptance checks. Deliver the journey and the few decisions that shape it. |
| Implement | Trace the shared component through the real entry point. Implement the main action, its feedback, and its recovery path. Account for loading, empty, failed, and successful outcomes where they exist. Preserve navigation, input, and permissions across supported layouts. Exercise the changed path. |
| Audit | Inspect the requested surface in context. Prioritize problems with a concrete task consequence. Use the audit guide’s finding format even for a short review. Make the principle explicit in each finding (e.g., H5, preventing errors). Include evidence and location, problem, user impact, severity with rationale, and a fix with an acceptance check. State what still needs runtime or participant evidence. |
| Refactor | Record the behavior users rely on, including shortcuts, return paths, stored state, and role restrictions. Pick the highest-impact actionable finding. Trace the proposed change through affected callers. Preserve the product’s rules and the meaning of its content or data. Explain any significant change to learned behavior and verify the old and new paths. |
| Validate | Walk the main task and recovery path against all ten heuristics within the changed scope. Compare sibling components, keyboard/focus behavior, supported layouts and input methods, relevant failure/loading states, and departures from platform conventions. Record observed outcomes, justified exceptions, and unverified checks. |

Match the deliverable to the request. A small fix needs a working change and concrete verification. An audit needs findings. A planning request can establish acceptance criteria before code exists. Use the term *usability testing* only when actual participants attempted tasks and their behavior was observed.

## Read only the references the decision requires

| Decision | Reference |
| --- | --- |
| Adopting or changing familiar behavior | [Jakob’s Law](references/jakobs-law.md) |
| Reviewing task coverage, including final validation | [Nielsen’s ten heuristics](references/nielsen-heuristics.md) |
| Reducing choice, recall, reach, or perceived delay | [Cognitive psychology](references/cognitive-psychology.md) |
| Choosing feedback, controls, states, or dialogs | [Interaction patterns](references/interaction-patterns.md) |
| Collecting input and recovering from errors | [Forms](references/form-design.md) |
| Comparing records, sorting, editing, or selecting rows | [Data tables](references/data-table-design.md) |
| Organizing destinations and preserving the return path | [Navigation](references/navigation-patterns.md) |
| Checking web accessibility criteria and evidence | [WCAG 2.2](references/accessibility-wcag.md) |
| Adapting tasks across widths, zoom, and input methods | [Responsive usability](references/responsive-usability.md) |
| Assigning severity, reporting evidence, or recording validation | [Audit checklist](references/usability-audit-checklist.md) |

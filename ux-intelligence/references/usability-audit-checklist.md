# Audit and validation evidence

1. Set the scope: task, user role, entry route, device/input, and build or artifact examined. Record any fixture assumptions.
2. Walk entry → action → confirmed outcome → return. Exercise an interruption or failure. Compare the same control on a sibling route. Identify confusing steps, hierarchy, navigation, unnecessary decisions, and unexpected changes using the [ten heuristic probes](nielsen-heuristics.md).
3. Check responsive layouts, keyboard path, and loading/error recovery where applicable. For a convention departure, name the expected behavior, observed difference, and task consequence. For accessibility findings, identify the specific criterion and evidence when possible.
4. Report evidence, confidence, and impact separately. A screenshot can show a missing visible label. It cannot establish an absent accessible name, a focus trap, or a failure rate. A code path can support a finding subject to its runtime conditions.

## Finding format

| Location and evidence | Problem | Principle or criterion | User impact | Severity and rationale | Recommended solution and acceptance check |
| --- | --- | --- | --- | --- | --- |
| Example fixture: invoice list, after Back, query resets | Returning from a record clears the active filter | H3, user control | A reviewer must reconstruct the worklist after inspecting each record | 2, recoverable but repeated in this journey | Restore the prior query and page. Open a filtered record, then return and check both. |

Rate severity using impact, likely frequency, and persistence. Record unknown frequency as unknown. Use 0 for no usability issue, 1 for cosmetic friction, 2 for a minor recoverable problem, 3 for major difficulty or a costly workaround, and 4 for a critical failure requiring resolution before release. A core task blocked for keyboard users can merit high severity even when prevalence is unknown. Rank findings by consequence and give the smallest fix that addresses the cause. [Nielsen’s severity ratings](https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/)

## Validation record

For each of H1–H10 on the changed journey, record *checked* with a method and observation, *issue* with a finding ID, *not applicable* with a reason, or *unverified* with the exact remaining probe. Group rows that share evidence. Surface the material results in the delivery summary. A finding-free inspection is bounded by the scope and evidence recorded.

| Method | What can be reported |
| --- | --- |
| Source inspection or screenshot review | Identified implementation path or visible behavior. Name runtime uncertainty. |
| Automated or manual interaction check | Exact path, inputs, settings, and observed outcome, including failures. |
| Participant usability test | Who participated, task attempted, evidence observed, and limitations. Use this label only when the session actually took place. [NN/g usability testing](https://www.nngroup.com/articles/usability-testing-101/) |

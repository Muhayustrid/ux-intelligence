# Actions, feedback, and interruptions

Prefer an existing control with the right semantics. Use a link for a destination, a button for a command, and a checkbox for a choice in a set. Name a consequential command with its object, such as “Archive 12 conversations.” Keep related screens consistent about when a setting takes effect. [HTML link semantics](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/a)

| State or interruption | Behavior to implement | Check |
| --- | --- | --- |
| Initial load or refresh | Acknowledge the request and indicate which region is updating. Keep usable prior results during a refresh when safe, with an explicit stale indicator if freshness matters. | A late response for a previous filter cannot replace the current result. |
| Empty collection or no matches | Give a first-use action when the collection is empty. For filtered results, preserve filters and expose a reset. | A server error or lack of permission cannot appear as a genuine zero. |
| Known failure | Explain the affected action, what survived, and how to correct or retry. Keep actionable errors next to the work. | Retry preserves valid input and respects permissions. |
| Unknown commit outcome | Preserve the transaction reference and reconcile with the authoritative state before inviting another attempt. | A timeout followed by a late success cannot produce a second commitment. |
| Success | Reflect committed state in the object itself. Use a brief snackbar for low-risk confirmation. Provide a durable result when it must be revisited. | Someone who misses the announcement can still determine the result. [Material 3 snackbar](https://m3.material.io/components/snackbar/guidelines) · [Android guidance](https://developer.android.com/develop/ui/compose/components/snackbar) |

**Dialogs.** Interrupt only when an immediate decision is needed. Use the project’s accessible modal with an accessible title, meaningful initial focus, inert background, visible exit, contained Tab/Shift+Tab, and Escape to close. Return focus to the opener or the logical successor if the opener disappeared. For destructive choices, consider initial focus on the safe action. A confirmation should name the object, scope, and consequence. Offer Undo only when reversal is truly supported. [WAI-ARIA modal dialog pattern](https://www.w3.org/WAI/ARIA/apg/patterns/dialog-modal/)

**Notifications.** Announce relevant updates without stealing focus. Reserve urgent announcements for genuinely urgent information. Keep required decisions and blocking failures available until resolved. Verify that rerenders do not repeatedly announce the same message. [WAI user notifications](https://www.w3.org/WAI/tutorials/forms/notifications/)

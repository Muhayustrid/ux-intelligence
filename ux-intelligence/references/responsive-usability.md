# Preserve the task across layouts

Choose widths from the app’s supported devices and observed layout breakpoints. Check a phone, tablet or intermediate width, and desktop. Include a point just either side of a breakpoint when controls move. Check landscape and touch input when relevant. Device names alone say little about available space, zoom, or input.

| Probe | Observe | Repair if needed |
| --- | --- | --- |
| Narrow viewport and zoom | At 320 CSS px equivalent width, can a user read and operate ordinary vertically scrolling content without two-axis page scrolling? | Reflow controls, wrap labels, and contain any essential two-dimensional comparison locally. Keep surrounding content usable. [W3C reflow guidance](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html) |
| Virtual keyboard and overlays | Focus the last field and introduce an error. Can the user see the field, correction, total, and submit action when needed? | Allow content to scroll into view. Account for safe areas and the keyboard. Check sticky controls with focus traversal. [Focus not obscured](https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html) |
| Touch, pointer, and keyboard | Activate adjacent controls and repeat using only the keyboard. Discover any action otherwise shown on hover, swipe, or drag. | Provide a visible/tappable path and ensure hit areas do not overlap. Measure actual targets against the applicable rule. [Target size](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html) |
| Content and state continuity | Use long names, large amounts, and text resize. Change width or rotation mid-task and return from detail. | Preserve input, selection, identity, and action scope across layout changes. Keep the meaningful reading and focus order. |

For dense work, ask which values must be visible *together*. A table with local scrolling can preserve comparison. A detail view may better support a single-record decision. Verify the same task outcome in each layout, including the recovery path. Record actual widths, input mode, method, and observed behavior. Mark device-only checks pending when using viewport emulation.

# Navigation and information architecture

Map the user’s entry point, the object they need, its parent collection, and the expected destination after completion. Group destinations by user vocabulary and task. Keep labels and ordering stable across sibling screens. Use meaningful page titles, a visible current location, and hierarchical headings.

| Decision | Apply the convention | Failure probe |
| --- | --- | --- |
| Route vs. action | Use real links for addressable web destinations and buttons for operations. Preserve modified-click, deep linking, reload, and history semantics. | Open a record in a new tab, reload it, then navigate from the filtered collection and use Back. [HTML links](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/a) |
| Top-level vs. local | Use app navigation for persistent destinations. Reserve in-page tabs for related panels where that interaction model fits. On Apple platforms, tab bars commonly switch top-level sections and sidebars can expose hierarchy. | Verify that switching sections preserves expected context and that the current destination remains identifiable. [Apple navigation and search](https://developer.apple.com/design/human-interface-guidelines/navigation-and-search) |
| Drill-down vs. overlay | Use a route when a record needs a durable address or substantial work. Use a dialog for a bounded decision with a clear return target. | Close or return and verify the prior query, page, scroll position, and focus as appropriate. |
| Navigation changes with width | Preserve the same destination names and scope across a sidebar, rail, or compact menu. Choose the product’s established pattern for its platform. | At tablet width and with keyboard alone, reach a secondary destination and return. |

For client-side routing, update document title and the current navigation state. Manage focus or announcements when content changes in place so that the new context can be found. Retain browser and system Back behavior along the documented journey. Reassess any shortcut that conflicts with a platform command.

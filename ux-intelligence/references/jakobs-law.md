# Jakob’s Law in an existing product

People bring expectations from other products. Preserve the relationship between a cue, an action, and its result. A museum website can use distinctive photography and type while keeping exhibit links openable in a new tab and audio playback controls recognizable. [Jakob’s Law](https://lawsofux.com/jakobs-law/)

1. Find the closest local precedent for the same task. Inspect its name, semantics, activation, focus, feedback, and return path. A component that looks similar may perform a different job.
2. Compare it with the target platform. On the web, a real link exposes a destination to the browser. On a native app, inspect the established navigation stack and system Back behavior. [HTML links](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/a) · [Apple navigation and search](https://developer.apple.com/design/human-interface-guidelines/navigation-and-search)
3. Preserve learned behavior when changing presentation. If the precedent blocks keyboard users or conceals a consequential outcome, fix the shared interaction where its callers can safely adopt the change.
4. For a novel interaction, identify the user benefit and how someone discovers, completes, and reverses it. Supply a visible alternative for hidden gestures. Treat assumed familiarity as a hypothesis until evidence supports it.

**Review example.** A team wants swipe-to-archive for messages. Retain the existing labeled Archive action, expose the same permissions and recovery on both paths, and keep the visual treatment within the current system. Check a first-time keyboard path and a frequent user’s shortcut.

# UX Intelligence

A portable Agent Skill for planning, building, auditing, refactoring, and validating user interfaces. It works across product domains. The agent chooses relevant guidance based on the audience, platform, and task. The skill can work alongside Anthropic’s frontend-design skill when a project also needs visual direction.

## Install for your macOS user

From the root of this checkout, run:

```sh
./install-global.command
```

The installer uses a shared copy for Codex and OpenCode and links it into the native skill locations for Claude Code, ZCode, DeepSeek Harness, and Antigravity. A local project installation is also supported. [Installation guide](INSTALLATION.md)

## Use the skill

Try “Use UX Intelligence to audit keyboard navigation in our photo editor. Prioritize findings and give an acceptance check for each fix.”

The entry point links to ten on-demand reference modules with sources. The validation report records scenario results and verification limits. [Skill instructions](ux-intelligence/SKILL.md) · [Validation report](VALIDATION.md)

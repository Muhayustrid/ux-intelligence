# Install UX Intelligence

Copy the complete `ux-intelligence/` directory into a skill discovery folder. Keep the folder name and its contents together. The ten reference files are part of the skill. No package manager, API key, framework, or build step is needed for the skill itself.

| Agent | Project discovery folder | Personal discovery folder | Check in a session opened on the target project |
| --- | --- | --- | --- |
| Codex CLI | `.agents/skills/` | `~/.agents/skills/` | Invoke `$ux-intelligence` followed by a task. [Codex skills](https://developers.openai.com/codex/skills/) |
| Claude Code | `.claude/skills/` | `~/.claude/skills/` | Invoke `/ux-intelligence` followed by a task. [Claude Code skills](https://code.claude.com/docs/en/skills) |
| OpenCode | `.opencode/skills/` | `~/.config/opencode/skills/` | Ask the agent to load the `ux-intelligence` skill and review a task. OpenCode also recognizes the Codex and Claude paths above. Pick one discovery location per intended scope. [OpenCode skills](https://opencode.ai/docs/skills/) |
| Other Agent Skills hosts | Use the host’s documented skills folder or import mechanism. | Host-specific | Inspect the discovered name and description, then ask it to load the skill and one relevant reference. [Agent Skills specification](https://agentskills.io/specification) |

## Global install on macOS

Run `./install-global.command` from the repository root in a normal Terminal session. The installer copies the complete bundle into `~/.agents/skills/ux-intelligence` for the current macOS user. OpenCode and Codex can discover that shared location. Links in the following native locations point to the same files.

| Harness | User-level link |
| --- | --- |
| ZCode | `~/.zcode/skills/ux-intelligence` · [ZCode skills](https://zcode.z.ai/en/docs/skill) |
| DeepSeek Harness | `~/.dsh/skills/ux-intelligence` for the default DSH home · [DeepSeek skill discovery](https://github.com/deepseek-ai/deepseek-harness/blob/master/docs/subsystems/skills.md) |
| Antigravity | `~/.gemini/config/skills/ux-intelligence` · [Antigravity skill locations](https://antigravity.google/docs/ide/skills) |
| Claude Code | `~/.claude/skills/ux-intelligence` · [Claude Code skills](https://code.claude.com/docs/en/skills) |

Run from any working directory by passing the absolute path to the installer. Keep it beside the skill folder. It verifies the copied files and the links. An identical installation can be reused. If it reports an existing, different installation, compare the two versions before replacing either. To check runtime discovery, open a session in a different project and ask the harness to load UX Intelligence and its navigation reference. In ZCode, refresh the Skills list if necessary.

## Example project install on macOS or Linux

Run from the directory containing the delivered `ux-intelligence/` folder. Set `skills_dir` to the discovery folder for your chosen project and agent. This example uses Codex in the current project. The guard keeps an existing installation intact.

```sh
skills_dir=".agents/skills"
(
  set -eu
  test -f ux-intelligence/SKILL.md
  mkdir -p "$skills_dir"
  dest="$skills_dir/ux-intelligence"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "An installation already exists at $dest. Compare it before updating." >&2
    exit 1
  fi
  cp -R ux-intelligence "$dest"
  test -f "$dest/references/interaction-patterns.md"
)
```

On Windows, copy the same folder using Explorer into the selected discovery folder. The resulting path ends in `skills/ux-intelligence/SKILL.md`. For updates, compare your installed copy with the new directory and preserve local modifications before replacing it. If the skill is missing from the agent’s list, check the folder depth, the current project, and the host’s skill permissions, then open a fresh session.

## Verify behavior

Try “Use UX Intelligence to audit the search and reading flow on a public help site. Show the most consequential issue and how to verify a fix.” The agent should examine available evidence, choose relevant references, and distinguish observed issues from checks needing a running UI.

For a new visual direction, invoke both skills and state the shared task, for example “Use UX Intelligence and frontend-design for a photo editor. Preserve keyboard shortcuts and the existing undo behavior.” UX Intelligence supplies task behavior and verification. Anthropic’s skill guides visual composition. Both remain independently usable. [Anthropic frontend-design](https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md)

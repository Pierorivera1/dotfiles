# Personal dotfiles

My agent skills, Claude Code and Codex settings, and Hyprland configuration.

## Install

On Linux, clone this repository to `~/dotfiles` and run:

```bash
bash ~/dotfiles/install.sh
```

The installer is safe to rerun after every pull. It:

- links each personal skill in `skills/` into `~/.agents/skills/` (Codex) and
  `~/.claude/skills/` (Claude Code), and removes links to skills that were
  deleted from the repository;
- links `claude/settings.json`, `claude/keybindings.json` and
  `claude/statusline.sh` into `~/.claude/`. An existing file with different
  content is first renamed to `<name>.bak-<timestamp>`;
- copies `codex/config.toml` to `~/.codex/config.toml` only when that file does
  not exist.

It uses `CLAUDE_CONFIG_DIR` and `CODEX_HOME` when they are set. Restart Claude
Code and Codex afterwards.

## Skills

Personal skills live in `skills/<skill-name>/SKILL.md`. Run the installer after
adding one. Edits to an existing skill take effect through the links.

Third-party skills are not stored here. [SKILLS.md](SKILLS.md) lists each one
with its `npx skills add` command, grouped by when to use it. Install them per
project, or globally with `-g`.

## Claude Code

`claude/settings.json` holds the default model and effort, the status line, the
theme and a SessionStart hook for herdr. Because the file is linked, changes made
from inside Claude Code show up in `git status`; commit the ones you want to
keep. `settings.local.json` stays on each machine.

`claude/keybindings.json` maps Alt+, and Alt+. to lower and raise the reasoning
effort. `claude/statusline.sh` draws the two-line status line and needs `jq`.

The herdr hook script is installed by herdr and is not tracked here.

## Codex

`codex/config.toml` holds portable preferences: reasoning effort, features, the
status line, theme and desktop settings. Codex writes machine-specific entries
to its active config (model, project trust, plugins, MCP servers), so the file
is copied once, not linked. To share a later change, edit it in both places.

Global instructions in `~/.codex/AGENTS.md` remain local. A local
`codex/AGENTS.md` is ignored by Git; if present, the installer links it.
Credentials, sessions, caches and herdr's `hooks.json` stay outside this
repository.

## Hyprland

The `hypr/` directory contains the active Omarchy 4.5 configuration, including
personal shortcuts, global workspace behavior, appearance, and lock and idle
settings. Super+S toggles the scratchpad. Its background dimming follows the
Omarchy default.

These files are a snapshot. Pulling the repository does not change the active
Hyprland config. To apply the settings on another Omarchy machine, run:

```bash
bash ~/dotfiles/hypr/install.sh
hyprctl reload
hyprctl configerrors
```

The installer backs up existing files before replacing them. It always keeps the
machine's own `monitors.lua`, and stops if that file is missing. The tracked
`monitors.lua` records this desktop's configuration for reference. Other settings,
including keyboard input and idle behavior, are copied from this desktop, so
review them before installing. Run the installer again after pulling changes;
the files are copied, not linked. The global workspace override depends on
Omarchy internals and may need adjustment after updates. The optional custom
workspace bar plugin is not included.

## References

- [Codex configuration](https://learn.chatgpt.com/docs/config-file/config-basic)
- [Local skills](https://learn.chatgpt.com/docs/build-skills)
- [Claude Code settings](https://code.claude.com/docs/en/settings)
- [Claude Code skills](https://code.claude.com/docs/en/skills)
- [npx skills](https://github.com/vercel-labs/skills)

# Machine setup checklist

Steps for an agent to bring an Omarchy machine (desktop or laptop) in line with
this repo. For each step: check first, act only if it is missing, then report
what was already there and what was changed.

Never touch `~/.config/hypr/monitors.lua`, workspace settings
(`global-workspaces.lua`, `hl.workspace_rule`), or anything else not listed here.
Leave every other Omarchy default as it is.

## 1. Repo is current

- Check: `git -C ~/dotfiles status -sb` after `git -C ~/dotfiles fetch`.
- If behind and the tree is clean: `git -C ~/dotfiles pull`.

## 2. Skills and agent settings

- Run `bash ~/dotfiles/install.sh`. It is safe to rerun and reports what it
  linked, kept or backed up.

## 3. Pomodoro plugin

- Check: `~/.config/omarchy/plugins/pierooo.pomodoro` exists and
  `~/.config/omarchy/shell.json` lists `pierooo.pomodoro` in the bar.
- If missing:
  `omarchy plugin add https://github.com/Pierorivera1/pomodoro-omarchy.git --enable`

## 4. Hyprland personal overrides

`hypr/personal.lua` holds only the shortcuts and settings changed from the
Omarchy 4.6 defaults:

| Change | Default it replaces |
| --- | --- |
| Super+Shift+S: screenshot | Google Maps |
| Super+Shift+W: WhatsApp (Super+Shift+Alt+G unbound) | Omawrite |
| Super+Shift+E: Ebbi | Email web app |
| Super+Shift+K: T3 Code | (none) |
| Super+Shift+L: To-do panel | (none) |
| Caps Lock is a normal Caps Lock; mouse sensitivity -0.75 | Compose key; 0 |
| Inactive windows 94% opaque, no dimming | Omarchy look |
| Larger floating btop, Bibata Modern Ice cursor, no titlebars | Omarchy look |
| Night light from 17:30 to 08:00 (`hypr/hyprsunset.conf`) | Off |

Super+Shift+F stays on the Omarchy default (Folio).

- Check: `~/.config/hypr/personal.lua` is a link to `~/dotfiles/hypr/personal.lua`.
  If not: `ln -sf ~/dotfiles/hypr/personal.lua ~/.config/hypr/personal.lua`.
- Check: the last line of `~/.config/hypr/hyprland.lua` is
  `require("hypr.personal")`. If not, append it (it must come after
  `require("default.hypr.toggles")`).
- Check: `~/.config/hypr/hyprsunset.conf` matches `~/dotfiles/hypr/hyprsunset.conf`.
  If not, back it up and copy the repo version.
- Remove duplicates: if `bindings.lua`, `input.lua`, `looknfeel.lua`,
  `autostart.lua` or `hyprland.lua` repeat any of the settings above, delete them
  there (back the file up first). A shortcut bound twice runs twice.
- Validate: `hyprctl reload` then `hyprctl configerrors` must print no errors.

## 5. Things the shortcuts need

Report anything missing; install it only if the user agrees.

- Ebbi: `~/.local/bin/ebbi`
- T3 Code: `~/.local/share/t3code/T3-Code.AppImage`
- To-do plugin: `~/.config/omarchy/plugins/pierooo.todo`
- Cursor: `~/.local/share/icons/Bibata-Modern-Ice`
- Night light: `command -v hyprsunset`

-- Personal Hyprland overrides, shared between desktop and laptop.
-- Only what differs from Omarchy 4.6 defaults. No monitor or workspace settings.
-- Loaded by `require("hypr.personal")` at the end of ~/.config/hypr/hyprland.lua.

local home = os.getenv("HOME")

-- Shortcuts -------------------------------------------------------------------

-- SUPER+SHIFT+S: screenshot instead of Google Maps.
o.rebind("SUPER + SHIFT + S", "Screenshot", "omarchy-capture-screenshot")

-- SUPER+SHIFT+W: WhatsApp instead of Omawrite. Free its old SUPER+SHIFT+ALT+G.
hl.unbind("SUPER + SHIFT + ALT + G")
o.rebind("SUPER + SHIFT + W", "WhatsApp", { webapp = "https://web.whatsapp.com/", focus = true })

-- SUPER+SHIFT+E: Ebbi instead of the Email web app.
o.rebind("SUPER + SHIFT + E", "Ebbi", { launch = home .. "/.local/bin/ebbi --view=dashboard" })

-- SUPER+SHIFT+K: T3 Code.
o.bind("SUPER + SHIFT + K", "T3 Code", { launch = home .. "/.local/share/t3code/T3-Code.AppImage" })

-- SUPER+SHIFT+L: to-do panel (pierooo.todo plugin).
o.bind("SUPER + SHIFT + L", "To-do", { panel = "pierooo.todo" })

-- Input -----------------------------------------------------------------------

hl.config({
  input = {
    kb_options = "caps:capslock",
    sensitivity = -0.75,
  },
})

-- Look and feel ---------------------------------------------------------------

-- Active window solid, inactive windows slightly transparent.
hl.config({
  decoration = {
    active_opacity = 1.0,
    inactive_opacity = 0.94,
    fullscreen_opacity = 1.0,
    dim_inactive = false,
    dim_modal = false,
    dim_around = 0.0,
  },
})
o.window(".*", { opacity = "1.0 override 0.94 override" })

-- btop gets its own larger floating size.
o.window("^org[.]omarchy[.]btop$", {
  tag = "-floating-window",
  float = true,
  size = { 1100, 750 },
  center = true,
})

-- Bibata Modern Ice cursor (in ~/.local/share/icons).
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")

-- No titlebars on floating windows. Must load after default.hypr.toggles.
if hl.plugin and hl.plugin.hyprbars then
  hl.config({ plugin = { hyprbars = { enabled = false } } })
end

-- Night light schedule from hypr/hyprsunset.conf.
o.launch_on_start("hyprsunset")

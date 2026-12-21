-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- ─────────────────────────────────────────────────────────────
-- Disable defaults
-- ─────────────────────────────────────────────────────────────

-- Default: Close window
hl.unbind("SUPER + W")
-- Default: Full screen
hl.unbind("SUPER + F")


-- ─────────────────────────────────────────────────────────────
-- Custom applications
-- ─────────────────────────────────────────────────────────────

-- Additional btop shortcut
o.bind("SUPER + SHIFT + T", "Activity", { tui = "btop" })

-- Replace Omawrite with Typora
hl.unbind("SUPER + SHIFT + W")
o.bind(
  "SUPER + SHIFT + W",
  "Typora",
  "uwsm-app -- typora --enable-wayland-ime"
)


-- ─────────────────────────────────────────────────────────────
-- Vim-style focus
-- ─────────────────────────────────────────────────────────────
--
hl.unbind("SUPER + J")
hl.unbind("SUPER + K")
hl.unbind("SUPER + L")

o.bind("SUPER + H", "Focus left", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + J", "Focus down", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus up", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "r" }))


-- ─────────────────────────────────────────────────────────────
-- Vim-style window movement
-- ─────────────────────────────────────────────────────────────

o.bind(
  "SUPER + SHIFT + H",
  "Swap window left",
  hl.dsp.window.swap({ direction = "l" })
)

o.bind(
  "SUPER + SHIFT + J",
  "Swap window down",
  hl.dsp.window.swap({ direction = "d" })
)

o.bind(
  "SUPER + SHIFT + K",
  "Swap window up",
  hl.dsp.window.swap({ direction = "u" })
)

o.bind(
  "SUPER + SHIFT + L",
  "Swap window right",
  hl.dsp.window.swap({ direction = "r" })
)


-- ─────────────────────────────────────────────────────────────
-- Vim-style resize (SUPER + ALT + HJKL)
-- ─────────────────────────────────────────────────────────────
-- Replaces the old group bindings on these keys; grouping is still on
-- SUPER + ALT + arrows. Also frees SUPER + ALT + L ("Cycle workspace layout
-- back") and SUPER + ALT + K ("Tmux keybindings").

hl.unbind("SUPER + ALT + H")
hl.unbind("SUPER + ALT + J")
hl.unbind("SUPER + ALT + K")
hl.unbind("SUPER + ALT + L")

o.bind("SUPER + ALT + H", "Shrink window width", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + ALT + L", "Grow window width", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + ALT + K", "Shrink window height", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
o.bind("SUPER + ALT + J", "Grow window height", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })


-- ─────────────────────────────────────────────────────────────
-- Vim-style move into split (SUPER + CTRL + HJKL)
-- ─────────────────────────────────────────────────────────────
-- Moves the window into the neighbouring split, which reshapes the layout
-- (swap only trades places). Replaces SUPER + CTRL + H ("Hardware menu"),
-- SUPER + CTRL + K ("Herdr keybindings") and SUPER + CTRL + L ("Lock system").

hl.unbind("SUPER + CTRL + H")
hl.unbind("SUPER + CTRL + J")
hl.unbind("SUPER + CTRL + K")
hl.unbind("SUPER + CTRL + L")

o.bind("SUPER + CTRL + H", "Move window left", hl.dsp.window.move({ direction = "left" }))
o.bind("SUPER + CTRL + J", "Move window down", hl.dsp.window.move({ direction = "down" }))
o.bind("SUPER + CTRL + K", "Move window up", hl.dsp.window.move({ direction = "up" }))
o.bind("SUPER + CTRL + L", "Move window right", hl.dsp.window.move({ direction = "right" }))


-- ─────────────────────────────────────────────────────────────
-- Move window between monitors
-- ─────────────────────────────────────────────────────────────

-- Replace default "Pop window out"
hl.unbind("SUPER + O")
o.bind(
  "SUPER + O",
  "Move window to right monitor",
  [[hyprctl dispatch 'hl.dsp.window.move({ monitor = "r" })']]
)

o.bind(
  "SUPER + I",
  "Move window to left monitor",
  [[hyprctl dispatch 'hl.dsp.window.move({ monitor = "l" })']]
)


-- ─────────────────────────────────────────────────────────────
-- Window controls
-- ─────────────────────────────────────────────────────────────

-- Close window moved from SUPER+W to SUPER+Q
o.bind(
  "SUPER + Q",
  "Close window",
  hl.dsp.window.close()
)

-- Fullscreen moved from SUPER+F to SUPER+M
hl.unbind("SUPER + M")
o.bind(
  "SUPER + M",
  "Full screen",
  hl.dsp.window.fullscreen({ mode = "fullscreen" })
)

o.bind(
  "SUPER + U",
  "Toggle workspace layout",
  "omarchy-hyprland-workspace-layout-toggle")



-- ─────────────────────────────────────────────────────────────
-- Custom launcher
-- ─────────────────────────────────────────────────────────────

o.bind(
  "SUPER + D",
  "Rofi launcher",
  "~/.config/rofi/scripts/launcher.sh --type 6 --style 1"
)

-- Personal Hyprland customizations that are not keybindings. Keybindings live
-- in ~/.config/hypr/bindings.lua.

-- ---------------------------------------------------------------------------
-- 1. Master layout look & feel.
-- ---------------------------------------------------------------------------
hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 5,
    border_size = 2,
    layout = "master",
  },

  decoration = {
    rounding = 2,
  },

  master = {
    mfact = 0.65,
    new_status = "master",
    orientation = "center",
    slave_count_for_center_master = 4,
  },
})

-- ---------------------------------------------------------------------------
-- 2. Keyboard layout: Spanish + Esperanto.
-- ---------------------------------------------------------------------------
hl.config({
  input = {
    kb_layout = "es",
    kb_options = "compose:caps,esperanto:qwerty",

    repeat_delay = 350,
  },
})

-- ---------------------------------------------------------------------------
-- 3. Autostart the night light (hyprsunset).
-- ---------------------------------------------------------------------------
o.launch_on_start("hyprsunset")

-- ---------------------------------------------------------------------------
-- 4. Window rules.
-- ---------------------------------------------------------------------------

-- KeePassXC is a reference app: float it so the master layout doesn't
-- squeeze it into a slave slot. No fixed size: it keeps its own geometry.
-- Matches both the XWayland and native Wayland class names.
o.window("^(KeePassXC|org.keepassxc.KeePassXC)$", { no_screen_share = true, float = true, center = true })

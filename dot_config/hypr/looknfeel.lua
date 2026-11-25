-- Personal look'n'feel overrides, replacing Omarchy's defaults.
-- https://wiki.hypr.land/Configuring/Basics/Variables/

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

hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 48 })
hl.workspace_rule({ workspace = "w[tv2]", gaps_out = 24 })

-- KeePassXC is a reference app: float it so the master layout doesn't
-- squeeze it into a slave slot. No fixed size: it keeps its own geometry.
-- Matches both the XWayland and native Wayland class names.
o.window("^(KeePassXC|org.keepassxc.KeePassXC)$", { no_screen_share = true, float = true, center = true })

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

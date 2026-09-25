-- ---------------------------------------------------------------------------
-- 1. Remove app bindings I don't use.
-- ---------------------------------------------------------------------------
local removed_app_bindings = {
  "SUPER + SHIFT + M",        -- Spotify
  "SUPER + ALT + RETURN",     -- Tmux
  "SUPER + SHIFT + SLASH",    -- Passwords (1Password)
  "SUPER + SHIFT + A",        -- ChatGPT
  "SUPER + SHIFT + ALT + A",  -- Grok
  "SUPER + SHIFT + C",        -- Calendar
  "SUPER + SHIFT + E",        -- Email
  "SUPER + SHIFT + ALT + E",  -- New email
  "SUPER + SHIFT + Y",        -- YouTube
  "SUPER + SHIFT + CTRL + G", -- Google Messages
  "SUPER + SHIFT + P",        -- Google Photos
  "SUPER + SHIFT + S",        -- Google Maps
  "SUPER + SHIFT + ALT + X",  -- X Post
}

for _, keys in ipairs(removed_app_bindings) do
  hl.unbind(keys)
end

-- ---------------------------------------------------------------------------
-- 2. Custom keybindings.
-- ---------------------------------------------------------------------------

-- Launcher on SUPER+P (the default "pseudo window" moved to SUPER+SHIFT+P).
hl.unbind("SUPER + P")
o.bind("SUPER + P", "Apps menu", "omarchy-menu toggle apps")
o.bind("SUPER + SHIFT + P", "Pseudo window", hl.dsp.window.pseudo())

-- SUPER+RETURN makes the active window the master (the previous suggested
-- "movetoroot active unstable" layoutmsg is not supported by the master
-- layout, so the binding emits no warning). The terminal moves to
-- SUPER+SHIFT+RETURN; the browser that used to sit there remains available on
-- SUPER+SHIFT+B.
hl.unbind("SUPER + RETURN")
hl.unbind("SUPER + SHIFT + RETURN")
o.bind("SUPER + RETURN", "Move window to master", hl.dsp.layout("swapwithmaster auto"))
o.bind("SUPER + SHIFT + RETURN", "Terminal", { omarchy = "terminal" })

-- Cycle windows with SUPER+J/K (defaults: J toggled split, K opened the
-- keybindings menu).
hl.unbind("SUPER + J")
hl.unbind("SUPER + K")
o.bind("SUPER + J", "Cycle windows forward", hl.dsp.layout("cyclenext"))
o.bind("SUPER + K", "Cycle windows backward", hl.dsp.layout("cycleprev"))

-- SUPER+L no longer toggles the workspace layout (that could strand a
-- workspace off master, with no obvious way back). L now moves focus right,
-- and the workspace-layout toggle lives on SUPER+ALT+L.
hl.unbind("SUPER + L")
o.bind("SUPER + L", "Focus right", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + ALT + L", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- The keybindings menu that used to live on SUPER+K now lives on SUPER+SHIFT+K
-- (SUPER+K is taken by the windows cycle above).
o.bind("SUPER + SHIFT + K", "Keybindings", "omarchy-menu-keybindings")

-- Cycle the ACTIVE WORKSPACE layout: master -> monocle -> dwindle -> scrolling.
-- Works on the workspace's own layout rule (like SUPER+ALT+L's toggle) so the
-- master layout is always one more press away, even after a stray layout change.
o.bind("SUPER + M", "Cycle layout", [[
bash -c '
ws=$(hyprctl activeworkspace -j | jq -r .id)
current=$(hyprctl activeworkspace -j | jq -r .tiledLayout)
case "$current" in
  master) next=monocle ;;
  monocle) next=dwindle ;;
  dwindle) next=scrolling ;;
  *) next=master ;;
esac
mkdir -p "$HOME/.local/state/omarchy/workspace-layouts"
printf "hl.workspace_rule({ workspace = \"%s\", layout = \"%s\" })\n" "$ws" "$next" > "$HOME/.local/state/omarchy/workspace-layouts/$ws.lua"
hyprctl eval "hl.workspace_rule({ workspace = \"$ws\", layout = \"$next\" })" >/dev/null 2>&1
omarchy-notification-send -u low "Layout: $next"
'
]])

-- Gemini on SUPER+SHIFT+G (the default had Signal there).
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "Gemini", { webapp = "https://gemini.google.com" })

-- Firefox on SUPER+SHIFT+X (the default had the X webapp there).
hl.unbind("SUPER + SHIFT + X")
o.bind("SUPER + SHIFT + X", "Firefox", { launch = "firefox" })

-- Telegram on SUPER+SHIFT+T: focus the window if running (switching
-- workspaces as needed), otherwise launch it. Relaunching the existing
-- instance also brings it back out of the tray.
o.bind("SUPER + SHIFT + T", "Telegram", "omarchy-launch-or-focus telegram \"uwsm-app -- /usr/bin/Telegram\"")

-- ---------------------------------------------------------------------------
-- 3. Master layout look & feel.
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
-- 4. Keyboard layout: Spanish + Esperanto.
-- ---------------------------------------------------------------------------
hl.config({
  input = {
    kb_layout = "es",
    kb_options = "compose:caps,esperanto:qwerty",

    repeat_delay = 350,
  },
})

-- ---------------------------------------------------------------------------
-- 5. Autostart the night light (hyprsunset).
-- ---------------------------------------------------------------------------
o.launch_on_start("hyprsunset")

-- ---------------------------------------------------------------------------
-- 6. Window rules.
-- ---------------------------------------------------------------------------

-- KeePassXC is a reference app: float it so the master layout doesn't
-- squeeze it into a slave slot. No fixed size: it keeps its own geometry.
-- Matches both the XWayland and native Wayland class names.
o.window("^(KeePassXC|org.keepassxc.KeePassXC)$", { no_screen_share = true, float = true, center = true })

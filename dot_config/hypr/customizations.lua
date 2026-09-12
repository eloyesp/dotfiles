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

-- SUPER+RETURN moves the active window to master/root and swaps it with the
-- master. The terminal moves to SUPER+SHIFT+RETURN; the browser that used to
-- sit there remains available on SUPER+SHIFT+B.
hl.unbind("SUPER + RETURN")
hl.unbind("SUPER + SHIFT + RETURN")
o.bind("SUPER + RETURN", "Move window to root", hl.dsp.layout("movetoroot active unstable"))
o.bind("SUPER + RETURN", "Swap window with master", hl.dsp.layout("swapwithmaster auto"))
o.bind("SUPER + SHIFT + RETURN", "Terminal", { omarchy = "terminal" })

-- Cycle windows with SUPER+J/K (defaults: J toggled split, K opened the
-- keybindings menu).
hl.unbind("SUPER + J")
hl.unbind("SUPER + K")
o.bind("SUPER + J", "Cycle windows forward", hl.dsp.layout("cyclenext"))
o.bind("SUPER + K", "Cycle windows backward", hl.dsp.layout("cycleprev"))

-- Cycle the global layout: master -> monocle -> dwindle -> scrolling.
local layout_order = { "master", "monocle", "dwindle", "scrolling" }
o.bind("SUPER + M", "Cycle layout", function()
  local current = hl.get_config("general.layout") or "dwindle"
  local next_layout
  for index, name in ipairs(layout_order) do
    if name == current then
      next_layout = layout_order[index % #layout_order + 1]
      break
    end
  end
  hl.config({ general = { layout = next_layout or "master" } })
end)

-- Gemini on SUPER+SHIFT+G (the default had Signal there).
hl.unbind("SUPER + SHIFT + G")
o.bind("SUPER + SHIFT + G", "Gemini", { webapp = "https://gemini.google.com" })

-- Firefox on SUPER+SHIFT+X (the default had the X webapp there).
hl.unbind("SUPER + SHIFT + X")
o.bind("SUPER + SHIFT + X", "Firefox", { launch = "firefox" })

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
  },
})

-- ---------------------------------------------------------------------------
-- 5. Autostart the night light (hyprsunset).
-- ---------------------------------------------------------------------------
o.launch_on_start("hyprsunset")

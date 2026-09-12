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

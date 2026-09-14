-- I need to fix the input key used for trouble because it is using META-T by
-- default in the snacks.picker plugin
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      layout = {
        fullscreen = true,
      },
      win = {
        input = {
          keys = {
            ["<a-t>"] = false, -- remove default
            ["<c-t>"] = { "trouble_open", mode = { "n", "i" } },
            ["<c-o>"] = { "tab", mode = { "n", "i" } },
          },
        },
      },
    },
  },
}

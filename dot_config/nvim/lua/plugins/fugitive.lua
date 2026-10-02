--- Add fugitive
return {
  "tpope/vim-fugitive",
  keys = {
    { "<leader>gw", "<cmd>Gwrite<cr>", desc = "Git write" },
    { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git blame" },
  },
  lazy = false,
}

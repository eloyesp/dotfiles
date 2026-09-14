-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

vim.opt.relativenumber = false
vim.opt.spelllang = {
  "es_mx",
  "en_us",
  "en",
  "eo",
}
vim.g.autoformat = false

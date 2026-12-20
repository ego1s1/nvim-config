-- bootstrap lazy.nvim, LazyVim and your plugins
--
vim.opt.termguicolors = true
require("config.lazy")

require("cp").setup({
  compiler = "g++-16",
})

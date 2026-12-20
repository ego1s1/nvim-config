return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      terminal_colors = true,
      contrast = "hard",
      transparent_mode = false,
      overrides = {
        Normal = { fg = "#ebdbb2", bg = "#1d2021" },
        NormalNC = { fg = "#ebdbb2", bg = "#1d2021" },
        NormalFloat = { fg = "#ebdbb2", bg = "#282828" },
        FloatBorder = { fg = "#665c54", bg = "#282828" },
        SignColumn = { bg = "#1d2021" },
        EndOfBuffer = { fg = "#282828", bg = "#1d2021" },
        CursorLine = { bg = "#282828" },
        LineNr = { fg = "#665c54", bg = "#1d2021" },
        CursorLineNr = { fg = "#fabd2f", bg = "#282828", bold = true },
        Folded = { fg = "#a89984", bg = "#282828" },
        Pmenu = { fg = "#ebdbb2", bg = "#282828" },
        PmenuSel = { fg = "#1d2021", bg = "#fabd2f", bold = true },
      },
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
}

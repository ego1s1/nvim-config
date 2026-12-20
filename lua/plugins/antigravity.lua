return {
  {
    "Showwaiyan/antigravity.nvim",
    cmd = {
      "AntigravityAsk",
      "AntigravitySelect",
      "AntigravityToggle",
      "AntigravityClose",
    },
    keys = {
      { "<leader>n", "<cmd>AntigravityToggle<cr>", desc = "Toggle Antigravity" },
      { "<leader>aa", "<cmd>AntigravityAsk<cr>", desc = "Ask Antigravity" },
      { "<leader>aa", ":AntigravityAsk ", mode = "v", desc = "Ask Antigravity (Visual)" },
      { "<leader>as", "<cmd>AntigravitySelect<cr>", desc = "Antigravity Preset" },
      { "<leader>as", ":AntigravitySelect<cr>", mode = "v", desc = "Antigravity Preset (Visual)" },
    },
    opts = {
      cmd = "agy",
      disable_links = false,
      ask = {
        split = "right",
        width = 0.4,
      },
      mappings = {
        scroll_up = "<C-u>",
        scroll_down = "<C-d>",
      },
    },
  },
}

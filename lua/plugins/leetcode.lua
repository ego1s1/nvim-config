return {
  {
    "kawre/leetcode.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
    cmd = { "Leet" },
    opts = {
      lang = "cpp",
      plugins = {
        non_standalone = true,
      },
    },
    keys = {
      { "<leader>Lm", "<cmd>Leet<cr>", desc = "LeetCode menu" },
      { "<leader>Ll", "<cmd>Leet list<cr>", desc = "LeetCode problem list" },
      { "<leader>Ld", "<cmd>Leet daily<cr>", desc = "LeetCode daily problem" },
      { "<leader>Lr", "<cmd>Leet random<cr>", desc = "LeetCode random problem" },
      { "<leader>Lt", "<cmd>Leet run<cr>", desc = "LeetCode run tests" },
      { "<leader>Ls", "<cmd>Leet submit<cr>", desc = "LeetCode submit" },
      { "<leader>Lo", "<cmd>Leet desc<cr>", desc = "LeetCode toggle description" },
      { "<leader>Lc", "<cmd>Leet console<cr>", desc = "LeetCode console" },
    },
  },
}

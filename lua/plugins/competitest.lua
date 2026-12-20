return {
  {
    "xeluxee/competitest.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      template_file = {
        cpp = vim.fn.expand("~/.config/nvim/templates/template.cpp"),
      },
      compile_command = {
        cpp = {
          exec = "g++-16",
          args = { "-std=c++20", "-O2", "-Wall", "-Wextra", "$(FNAME)", "-o", "$(FNOEXT)" },
        },
      },
    },
    keys = {
      { "<leader>Tr", "<cmd>CompetiTest run<cr>", desc = "CompetiTest run testcases" },
      { "<leader>Ta", "<cmd>CompetiTest add_testcase<cr>", desc = "CompetiTest add testcase" },
      { "<leader>Te", "<cmd>CompetiTest edit_testcase<cr>", desc = "CompetiTest edit testcase" },
      { "<leader>Td", "<cmd>CompetiTest delete_testcase<cr>", desc = "CompetiTest delete testcase" },
      { "<leader>Tp", "<cmd>CompetiTest receive problem<cr>", desc = "CompetiTest receive problem" },
    },
  },
}

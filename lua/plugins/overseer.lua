return {
  {
    "stevearc/overseer.nvim",
    opts = {
      task_list = { direction = "bottom" },
    },
    keys = {
      {
        "<leader>cb",
        function()
          vim.cmd.write()
          local file = vim.fn.expand("%:p")
          local exe = vim.fn.expand("%:p:r")
          require("overseer").new_task({
            cmd = {
              "g++-16",
              "-std=c++20",
              "-O2",
              "-Wall",
              "-Wextra",
              file,
              "-o",
              exe,
            },
            components = {
              "default",
              { "on_output_quickfix", open = true },
            },
          }):start()
        end,
        desc = "C++ build (overseer)",
      },
      { "<leader>ot", "<cmd>OverseerToggle<cr>", desc = "Overseer task list" },
    },
  },
}

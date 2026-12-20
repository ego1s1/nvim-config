local map = vim.keymap.set

-- Open a split terminal for a task, and once the job exits arm <Esc> to dismiss it.
local function task_split(cmd)
  vim.cmd.write()
  vim.cmd("split")
  vim.cmd("terminal " .. cmd)

  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_create_autocmd("TermClose", {
    buffer = buf,
    once = true,
    callback = function()
      local function dismiss()
        if vim.api.nvim_buf_is_valid(buf) then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end
      -- The task is done: <Esc> now closes the split instead of doing nothing.
      vim.keymap.set("t", "<Esc>", dismiss, { buffer = buf, desc = "Dismiss finished task" })
      vim.keymap.set("n", "<Esc>", dismiss, { buffer = buf, desc = "Dismiss finished task" })
    end,
  })
end

-- Compile
local function compile()
  local file = vim.fn.expand("%")
  local exe = vim.fn.expand("%:r")
  task_split(
    "g++-16 -std=c++20 -O2 -Wall -Wextra " .. vim.fn.shellescape(file) .. " -o " .. vim.fn.shellescape(exe)
  )
end

-- Run
local function run()
  local exe = "./" .. vim.fn.expand("%:r")
  task_split(vim.fn.shellescape(exe))
end

-- Compile & Run
local function compile_run()
  local file = vim.fn.expand("%")
  local exe = vim.fn.expand("%:r")
  task_split(
    "g++-16 -std=c++20 -O2 -Wall -Wextra "
      .. vim.fn.shellescape(file)
      .. " -o "
      .. vim.fn.shellescape(exe)
      .. " && "
      .. vim.fn.shellescape("./" .. exe)
  )
  vim.cmd("startinsert")
end

-- Zig (same split-terminal flow as C++ above)
local function zig_build()
  task_split("zig build")
end

local function zig_run()
  task_split("zig build run")
  vim.cmd("startinsert")
end

local function zig_test()
  task_split("zig build test")
end

-- Leader mappings (split terminal)
map("n", "<leader>cc", compile, { desc = "Compile C++" })
map("n", "<leader>cr", run, { desc = "Run executable" })
map("n", "<leader>ca", compile_run, { desc = "Compile & Run" })

-- Home-row main mappings
map("n", "<leader>j", compile, { desc = "Compile C++" })
map("n", "<leader>k", run, { desc = "Run executable" })
map("n", "<leader>l", compile_run, { desc = "Compile & Run" })

-- Zig (split terminal, like C++ above)
map("n", "<leader>zb", zig_build, { desc = "Zig build" })
map("n", "<leader>zr", zig_run, { desc = "Zig build + run" })
map("n", "<leader>zt", zig_test, { desc = "Zig test" })

-- Override LazyVim's default <leader>n (Notification History) with Antigravity toggle
map("n", "<leader>n", "<cmd>AntigravityToggle<cr>", { desc = "Toggle Antigravity" })

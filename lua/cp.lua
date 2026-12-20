local M = {}

-- Change this if your compiler has a different name.
local COMPILER = "g++-16"

local function split_term(cmd)
  vim.cmd("botright 12split")
  vim.cmd("terminal " .. cmd)
  vim.cmd("startinsert")
end

local function cpp_info()
  local file = vim.fn.expand("%:p")
  local exe = vim.fn.expand("%:p:r")
  return file, exe
end

function M.compile()
  vim.cmd("write")

  local file, exe = cpp_info()

  split_term(
    COMPILER .. " -std=c++20 -O2 -Wall -Wextra " .. vim.fn.shellescape(file) .. " -o " .. vim.fn.shellescape(exe)
  )
end

function M.run()
  vim.cmd("write")

  local _, exe = cpp_info()

  split_term(vim.fn.shellescape(exe))
end

function M.compile_run()
  vim.cmd("write")

  local file, exe = cpp_info()

  split_term(
    COMPILER
      .. " -std=c++20 -O2 -Wall -Wextra "
      .. vim.fn.shellescape(file)
      .. " -o "
      .. vim.fn.shellescape(exe)
      .. " && "
      .. vim.fn.shellescape(exe)
  )
end

function M.setup(opts)
  opts = opts or {}

  if opts.compiler then
    COMPILER = opts.compiler
  end

  local map = vim.keymap.set

  if opts.compile then
    map("n", opts.compile, M.compile, { desc = "Compile C++" })
  end
  if opts.run then
    map("n", opts.run, M.run, { desc = "Run executable" })
  end
  if opts.compile_run then
    map("n", opts.compile_run, M.compile_run, { desc = "Compile & Run" })
  end

  vim.api.nvim_create_user_command("Compile", M.compile, {})
  vim.api.nvim_create_user_command("Run", M.run, {})
  vim.api.nvim_create_user_command("CompileRun", M.compile_run, {})
end

return M

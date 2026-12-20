# nvim-config

Personal [LazyVim](https://github.com/LazyVim/LazyVim) configuration with AI assistants, competitive programming, and C++/Zig/Python tooling.

## Features

- **Theme**: Gruvbox (hard dark) with custom highlights
- **AI**:
  - `antigravity.nvim` (`<leader>n` toggle, `<leader>aa` ask, `<leader>as` presets)
  - `opencode.nvim` (`<leader>oa` ask, `<leader>ox` action, `<leader>ot` toggle, `go` operator)
- **Competitive Programming**: `competitest.nvim` (`<leader>T*`), `leetcode.nvim` (`<leader>L*`), custom C++ template & auto-insert on `*.cpp`
- **Build & Run**: C++ (`<leader>j`/`k`/`l`, `<leader>cc`/`cr`/`ca`, `<leader>cb` via `overseer.nvim`) and Zig (`<leader>zb`/`zr`/`zt`)
- **Editing**: `nvim-cmp` (quiet buffer source, `<Tab>` confirm/jump), auto-reload on disk change (`autoread` + `checktime`)
- **LazyVim Extras**: `nvim-cmp`, `yanky`, `snacks_explorer`, `python`, `markdown`, `dot`, `mini-hipatterns`

## Dependencies

- `neovim` (>= 0.10)
- `git`
- `g++-16` (for C++ compile/run, `competitest.nvim`, `overseer.nvim`)
- `zig` (optional, for `<leader>z*`)
- `agy` — Antigravity CLI (optional, for `antigravity.nvim`)
- `opencode` (optional, for `opencode.nvim`)
- A Nerd Font (for icons)

## Replication

```bash
# Install core dependencies (macOS / Homebrew)
brew install neovim git gcc zig

# Optional: Antigravity CLI
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Clone config and restore pinned plugins from lazy-lock.json
git clone https://github.com/ego1s1/nvim-config.git ~/.config/nvim
nvim --headless "+Lazy! restore" +qa
```

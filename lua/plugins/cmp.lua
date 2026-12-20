return {
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      -- Quiet the buffer source: only after 4+ chars, max 10 items,
      -- so LSP results dominate instead of random buffer words.
      -- (cmp sources are a flat list once merged, not nested groups.)
      local function quiet(source)
        if source.name == "buffer" then
          source.keyword_length = 4
          source.max_item_count = 10
        end
      end
      for _, s in ipairs(opts.sources or {}) do
        if s.name then
          quiet(s)
        else
          for _, sub in ipairs(s) do
            quiet(sub)
          end
        end
      end
      -- Tab accepts the visible suggestion; otherwise jump snippet, else literal Tab.
      local cmp = require("cmp")
      opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.confirm({ select = true })
          elseif vim.snippet.active({ direction = 1 }) then
            vim.schedule(function()
              vim.snippet.jump(1)
            end)
          else
            fallback()
          end
        end, { "i", "s" }),
      })
    end,
  },
  {
    -- Don't load friendly-snippets' global set (uuid, date, time,
    -- copyright, ...) for every filetype. Language snippets still load.
    "garymjr/nvim-snippets",
    opts = {
      global_snippets = {},
    },
  },
}

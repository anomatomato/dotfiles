-- stylua: ignore
if true then return {} end

---@type LazySpec
return {
  "sudo-tee/opencode.nvim",
  config = function()
    require("opencode").setup({})
  end,
  dependencies = {
    {
      "MeanderingProgrammer/render-markdown.nvim",
      opts = {
        anti_conceal = { enabled = false },
        file_types = { "markdown", "opencode_output" },
      },
      ft = { "markdown", "Avante", "copilot-chat", "opencode_output" },
    },
    -- Optional, for file mentions and commands completion, pick only one
    "saghen/blink.cmp",
    -- 'hrsh7th/nvim-cmp',

    -- Optional, for file mentions picker, pick only one
    "folke/snacks.nvim",
    -- 'nvim-telescope/telescope.nvim',
    -- 'ibhagwan/fzf-lua',
    -- 'nvim_mini/mini.nvim',
  },
}
---return {
---  "nickjvandyke/opencode.nvim",
---  version = "*", -- Latest stable release
---  dependencies = {
---    {
---      "folke/snacks.nvim",
---      opts = function(_, opts)
---        opts.input = vim.tbl_deep_extend("force", opts.input or {}, {
---          enabled = true, -- Enhances Ask
---        })
---        opts.picker = vim.tbl_deep_extend("force", opts.picker or {}, {
---          enabled = true, -- Enhances Select
---          win = {
---            input = {
---              keys = {
---                ["<a-o>"] = { "opencode_send", mode = { "n", "i" } },
---              },
---            },
---          },
---        })
---        opts.picker.actions = opts.picker.actions or {}
---        opts.picker.actions.opencode_send = function(picker) ---@param picker snacks.Picker
---          local items = vim.tbl_map(function(item) ---@param item snacks.picker.Item
---            return item.file and require("opencode").format({ path = item.file, from = item.pos, to = item.end_pos })
---              or item.text
---          end, picker:selected({ fallback = true }))
---
---          require("opencode").prompt(table.concat(items, ", ") .. " ")
---        end
---        return opts
---      end,
---    },
---    {
---      "saghen/blink.cmp",
---      opts = function(_, opts)
---        -- Configure blink.cmp to show completions in Ask from opencode.nvim's
---        -- in-process LSP. Only applicable when using snacks.input.
---        opts.sources = opts.sources or {}
---        opts.sources.default = { "lsp", "buffer" }
---        opts.sources.per_filetype = opts.sources.per_filetype or {}
---        opts.sources.per_filetype.opencode_ask = { "lsp", "buffer" }
---        opts.sources.providers = opts.sources.providers or {}
---        opts.sources.providers.lsp = opts.sources.providers.lsp or {}
---        opts.sources.providers.lsp.fallbacks = {}
---        return opts
---      end,
---    },
---    {
---      "nvim-lualine/lualine.nvim",
---      opts = function(_, opts)
---        -- Show the currently connected server and its status.
---        -- Wrapped so require("opencode") is resolved at statusline render time
---        -- (after opencode is loaded), not when lualine's opts runs.
---        opts.sections = opts.sections or {}
---        opts.sections.lualine_z = {
---          function()
---            return require("opencode").statusline()
---          end,
---        }
---        return opts
---      end,
---    },
---  },
---  config = function()
---    ---@type opencode.Opts
---    vim.g.opencode_opts = {
---      -- Your configuration, if any; goto definition on the type for details
---    }
---
---    -- Recommended/example keymaps
---    vim.keymap.set({ "n", "x" }, "<C-a>", function()
---      require("opencode").ask("@this: ")
---    end, { desc = "Ask OpenCode…" })
---    vim.keymap.set({ "n", "x" }, "<C-x>", function()
---      require("opencode").select()
---    end, { desc = "Select OpenCode…" })
---    vim.keymap.set({ "n", "x" }, "go", function()
---      return require("opencode").operator("@this ")
---    end, { desc = "Append range to OpenCode", expr = true })
---    vim.keymap.set({ "n" }, "goo", function()
---      return require("opencode").operator("@this ") .. "_"
---    end, { desc = "Append line to OpenCode", expr = true })
---    vim.keymap.set({ "n" }, "<S-C-u>", function()
---      require("opencode").command("session.half.page.up")
---    end, { desc = "Scroll OpenCode up" })
---    vim.keymap.set({ "n" }, "<S-C-d>", function()
---      require("opencode").command("session.half.page.down")
---    end, { desc = "Scroll OpenCode down" })
---  end,
---}

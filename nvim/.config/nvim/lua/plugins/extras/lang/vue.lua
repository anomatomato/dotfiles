return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if not opts.ensure_installed then
        opts.ensure_installed = {}
      end
      vim.list_extend(opts.ensure_installed, { "vue" })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      -- { "jose-elias-alvarez/nvim-lsp-ts-utils" }, -- Optional, for better TS integration
    },
    opts = {
      servers = {
        -- vtsls = {
        --   settings = {
        --     vtsls = {
        --       tsserver = {
        --         globalPlugins = {
        --           {
        --             name = "@vue/typescript-plugin",
        --             location = vim.fn.stdpath("data")
        --               .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
        --             languages = { "vue" },
        --           },
        --         },
        --       },
        --     },
        --   },
        -- },
        -- Custom vue_ls server (if needed)
        vue_ls = {
          -- This will be merged with the custom server definition
          filetypes = { "vue" },
          on_init = function(client)
            client.handlers["tsserver/request"] = function(_, result, context)
              local ts_clients = vim.lsp.get_clients({ bufnr = context.bufnr, name = "vtsls" })
              if #ts_clients == 0 then
                vim.notify(
                  "Could not find `vtsls` lsp client, `vue_ls` would not work without it.",
                  vim.log.levels.ERROR
                )
                return
              end
              local ts_client = ts_clients[1]
              local param = unpack(result)
              local id, command, payload = unpack(param)
              ts_client:exec_cmd({
                title = "vue_request_forward",
                command = "typescript.tsserverRequest",
                arguments = { command, payload },
              }, { bufnr = context.bufnr }, function(_, r)
                local response = r and r.body
                local response_data = { { id, response } }
                client:notify("tsserver/response", response_data)
              end)
            end
          end,
        },
      },
    },
  },
  -- Register vue_ls as a custom server
  -- {
  --   "williamboman/mason-lspconfig.nvim",
  --   opts = function(_, opts)
  --     opts.ensure_installed = opts.ensure_installed or {}
  --     vim.list_extend(opts.ensure_installed, { "vue-language-server" })
  --   end,
  -- },
}

-- all inspiration from kickstart.nvim
-- https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua

return {
  {
    "j-hui/fidget.nvim",
    tag = "legacy",
    event = "LspAttach",
    config = function()
      require("fidget").setup({
        notification = {
          window = {
            winblend = 0,
          },
        },
      })
    end
  },
  {
    "seblj/nvim-echo-diagnostics",
    enabled = false,
    event = "VeryLazy",
    config = function()
      -- echo diagnostics to statusline
      local echo_diagnostics = require("echo-diagnostics")
      echo_diagnostics.setup({
        show_diagnostic_number = true,
        show_diagnostic_source = true,
      })
      vim.api.nvim_create_autocmd("CursorHold", {
        pattern = { "*" },
        callback = echo_diagnostics.echo_line_diagnostic,
      })
    end
  },
  {
    "neovim/nvim-lspconfig",
    event = "VeryLazy",
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      "folke/neodev.nvim",
    },
    config = function()
      -- diagnostics setup
      vim.diagnostic.config({
        virtual_text = false,
        float = {
          severity_sort = true,
          border = "solid",
          source = "if_many",
        },
        signs = true,
        severity_sort = true,
        update_in_insert = false,
        underline = true,
      })

      vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "View current diagnostic" })
      vim.keymap.set("n", "<Leader>da", vim.diagnostic.setloclist, { desc = "List diagnostics" })

      -- lsp custom attach
      local on_attach = function(client, bufnr)
        local lsp_map = function(mode, keys, func, desc)
          vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = desc })
        end

        -- keymaps taken from kickstart and lsp-zero
        lsp_map("n", "K", vim.lsp.buf.hover, "Hover docs")
        lsp_map("n", "<C-k>", vim.lsp.buf.signature_help, "Signature docs")
        lsp_map("n", "gd", vim.lsp.buf.definition, "Goto definition")
        lsp_map("n", "gD", vim.lsp.buf.declaration, "Goto declaration")
        lsp_map("n", "gI", vim.lsp.buf.implementation, "Goto implementation")
        lsp_map("n", "gT", vim.lsp.buf.type_definition, "Goto type definition")
        lsp_map("n", "gR", require("telescope.builtin").lsp_references, "List references")
        lsp_map("n", "<Leader>rs", vim.lsp.buf.rename, "Rename symbol")
        lsp_map("n", "<Leader>ca", vim.lsp.buf.code_action, "Code action")
        lsp_map("n", "<Leader>ds", require("telescope.builtin").lsp_document_symbols, "Document symbols")
        lsp_map("n", "<Leader>ws", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Workspace symbols")
        lsp_map("n", "<Leader>fl", function() vim.lsp.buf.format({ async = true }) end, "Format: LSP")

        if client.name == "eslint" then
          lsp_map("n", "<Leader>fs", function() vim.cmd("EslintFixAll") end, "Format: ESLint")
        end
      end

      -- https://github.com/williamboman/mason-lspconfig.nvim#available-lsp-servers
      -- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md

      local servers = {
        bashls = {
          filetypes = { "sh", "zsh" },
        },
        biome = {},
        cssls = {
          css = {
            lint = { unknownAtRules = "ignore" },
          }
        },
        eslint = {
          filetypes = { "javascript", "typescript", "vue" },
        },
        html = {},
        jsonls = {},
        lua_ls = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = "Disable" },
            telemetry = { enable = false },
          },
        },
        psalm = {}, -- php :(
        pyright = {},
        solargraph = {},
        tailwindcss = {
          suggestions = false,
          filetypes = { "css", "eruby", "html", "postcss", "vue" },
        },
        vue_ls = {
          filetypes = { "vue" },
        },
        yamlls = {},
      }

      require("neodev").setup()

      -- nvim-cmp supports additional completion capabilities, so broadcast that to servers
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

      -- configure lsp servers
      for server_name, server_config in pairs(servers) do
        -- for migrated servers, set configuration using vim.lsp.config
        local opts = {
          capabilities = capabilities,
          on_attach = on_attach,
          settings = server_config,
        }
        if server_config.filetypes then
          opts.filetypes = server_config.filetypes
        end
        vim.lsp.config(server_name, opts)
      end

      -- point pyright at a project-local uv/venv interpreter when one exists
      vim.lsp.config("pyright", {
        before_init = function(_, config)
          local root = config.root_dir or vim.fn.getcwd()
          local venv_python = vim.fs.joinpath(root, ".venv", "bin", "python")
          if vim.uv.fs_stat(venv_python) then
            config.settings = config.settings or {}
            config.settings.python = config.settings.python or {}
            config.settings.python.pythonPath = venv_python
          end
        end,
      })

      require("mason").setup({
        ui = {
          backdrop = 100,
        },
      })

      vim.keymap.set("n", "<Leader>mm", function() vim.cmd("Mason") end, { desc = "Mason" })

      -- ensure the servers above are installed
      local mason_lspconfig = require("mason-lspconfig")

      mason_lspconfig.setup({
        ensure_installed = vim.tbl_keys(servers),
        automatic_enable = { exclude = {} },
      })
    end,
  }
}

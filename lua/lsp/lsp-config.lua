-----------------------------------------------------
-- 🧠 Neovim LSP Setup (v0.11.4+ - Corrected)
-----------------------------------------------------------
return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp", -- Assuming you are using blink.cmp, keep the capabilities
    "onsails/lspkind.nvim",
    "L3MON4D3/LuaSnip",
  },
  config = function()
    local lsp = vim.lsp
    local mason = require("mason")
    local mason_lsp = require("mason-lspconfig")
    local lspconfig = require("lspconfig") -- Load nvim-lspconfig for config defaults

    -- Ensure 'config.language' is available for the list of servers and settings
    local servers = require("config.lang").lsp_servers
    local server_opts = require("config.language").cmp_settings

    -- 1. Setup Mason for installing LSPs
    mason.setup()
    mason_lsp.setup({
      ensure_installed = servers,
      automatic_installation = true,
    })

    -- 2. Setup Diagnostics (This part is correct)
    vim.diagnostic.config({
      virtual_text = { prefix = "●" },
      update_in_insert = true,
      severity_sort = true,
      float = { border = "rounded", source = "always" },
    })

    -- 3. Define on_attach function (This part is correct)
    local on_attach = function(client, bufnr)
      local opts = { buffer = bufnr, noremap = true, silent = true }
      local keymap = vim.keymap.set

      -- LSP Mappings
      keymap("n", "gd", lsp.buf.definition, opts)
      keymap("n", "gr", lsp.buf.references, opts)
      keymap("n", "gi", lsp.buf.implementation, opts)
      keymap("n", "K", lsp.buf.hover, opts)
      keymap("n", "<leader>rn", lsp.buf.rename, opts)
      keymap("n", "<leader>ca", lsp.buf.code_action, opts)
      keymap("n", "<leader>f", function()
        lsp.buf.format({ async = true })
      end, opts)

      -- Diagnostic Mappings
      keymap("n", "[d", vim.diagnostic.goto_prev, opts)
      keymap("n", "]d", vim.diagnostic.goto_next, opts)

      -- Add server-specific client settings if needed
      -- e.g., if client.name == 'tsserver' then ... end
    end

    -- 4. Set LSP Capabilities from your completion plugin (Correct)
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- 5. Modern LSP Configuration using lspconfig's .setup()
    -- This handles the configuration and on_attach for all installed servers.
    -- It correctly uses the modern vim.lsp.config/enable internally.
    -- Loop over your custom settings to *merge* them with lspconfig defaults.
    for name, config in pairs(server_opts) do
      -- lspconfig.<name>.setup will now call vim.lsp.config() internally
      lspconfig[name].setup({
        on_attach = on_attach,
        capabilities = capabilities,
        settings = config.settings, -- Merge your custom settings
        -- The root_dir and cmd are usually handled by lspconfig and mason
        -- unless you need to override them.
      })
    end

    -- Fallback for any servers installed by mason but not in your `server_opts`
    -- This ensures all servers installed by mason are configured minimally.
    mason_lsp.setup_handlers({
      -- For servers with specific options in `server_opts`, the loop above handles it.
      -- For all others, we provide a default setup:
      function(server_name)
        if not server_opts[server_name] then
          lspconfig[server_name].setup({
            on_attach = on_attach,
            capabilities = capabilities,
          })
        end
      end,
    })
  end,
}

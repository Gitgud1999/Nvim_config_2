return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Setup Mason first
      require("mason").setup({
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
          }
        }
      })
      
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      
      local on_attach = function(_, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc, silent = true, noremap = true })
        end
        map("n", "K", vim.lsp.buf.hover, "LSP Hover")
        map("n", "<leader>cd", vim.lsp.buf.definition, "Go to Definition")
        map("n", "<leader>cr", vim.lsp.buf.references, "Find References")
        map("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
        map("n", "<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
      end
      
      -- Setup mason-lspconfig for automatic server installation
      local servers = {
        "ts_ls",
      --  "ruby_lsp",
        "html",
        "lua_ls",
        "clangd",
        "pyright",
        "julials",
        "bashls",
        "yamlls",
        "jsonls",

        -- verilog server test
        "verible",
      }
      
      require("mason-lspconfig").setup({
        ensure_installed = servers,
        automatic_installation = true,
      })
      
      -- Setup each server using vim.lsp.config
      for _, server in ipairs(servers) do
        vim.lsp.config(server, {
          capabilities = capabilities,
          on_attach = on_attach,
        })
      end
      
      -- Rust: use rustup's rust-analyzer so it always matches cargo.
      -- Kept out of `servers` because Mason's copy goes stale and breaks.
      vim.lsp.config("rust_analyzer", {
        cmd = { vim.fn.expand("~/.cargo/bin/rust-analyzer") },
        capabilities = capabilities,
        on_attach = on_attach,
      })

      -- Enable all configured servers
      vim.lsp.enable(servers)
      vim.lsp.enable("rust_analyzer")
    end,
  },
}

return {
    "glepnir/lspsaga.nvim",
    event = "LspAttach",
    config = function()
      require("lspsaga").setup({
        ui = {
          border = "rounded",
          winblend = 10,
          expand = "",
          collapse = "",
          code_action = "💡",
          incoming = " ",
          outgoing = " ",
          hover = " ",
        },
        symbol_in_winbar = { enable = false },
        code_action = { keys = { quit = "q", exec = "<CR>" } },
        lightbulb = { enable = false },
      })

      local keymap = vim.keymap.set
      keymap("n", "gh", "<cmd>Lspsaga hover_doc<CR>", { desc = "LSP Hover" })
      keymap("n", "gd", "<cmd>Lspsaga peek_definition<CR>", { desc = "Peek Definition" })
      keymap("n", "ga", "<cmd>Lspsaga code_action<CR>", { desc = "Code Action" })
      keymap("n", "gD", "<cmd>Lspsaga goto_definition<CR>", { desc = "Goto Definition" })
    end,
  }

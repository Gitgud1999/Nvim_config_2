return {
  "nvimtools/none-ls.nvim",
  config = function()
    local null_ls = require("null-ls")
    null_ls.setup({
      sources = {
        -- Python only; both tools are installed through Mason
        null_ls.builtins.formatting.isort.with({ extra_args = { "--profile", "black" } }),
        null_ls.builtins.formatting.black,
      },
    })

    vim.keymap.set("n", "<leader>fm", function() vim.lsp.buf.format({ async = true }) end, { desc = "Format File" })
  end,
}

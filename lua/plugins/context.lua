return {
  "nvim-treesitter/nvim-treesitter-context",
  event = "BufReadPost",
  config = function()
    require("treesitter-context").setup({
      enable = true,
      max_lines = 3, -- show top 3 context lines (e.g. current function/class)
    })
  end,
}

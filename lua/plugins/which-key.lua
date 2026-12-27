return {

    {
  "folke/which-key.nvim",
  event = "VeryLazy",
  config = function()
    local wk = require("which-key")
    wk.setup({})
    wk.add({
      { "<leader>c", group = "Code" },
      { "<leader>d", group = "Debug" },
      { "<leader>f", group = "Find / Format" },
      { "<leader>g", group = "Git" },
      { "<leader>r", group = "Run Tests / Rename" },
      { "<leader>T", group = "Terminal" },
    })
  end,
}

}

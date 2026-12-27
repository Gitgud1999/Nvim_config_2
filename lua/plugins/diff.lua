return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
      { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Open Diffview" },
      { "<leader>gh", "<cmd>DiffviewFileHistory<CR>", desc = "File History" },
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("diffview").setup({
        use_icons = true,
        enhanced_diff_hl = true,
        view = {
          default = { layout = "diff2_horizontal" },
        },
        keymaps = {
          view = {
            ["q"] = "<cmd>DiffviewClose<CR>",
          },
        },
      })
    end,
  }

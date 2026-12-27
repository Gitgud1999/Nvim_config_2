-- lua/plugins/themes.lua
return {
  -- ❄️ Nord (startup theme, matches kitty and tmux)
  {
    "gbprod/nord.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🎨 OneDark
  {
    "navarasu/onedark.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🐈 Catppuccin
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    priority = 1000,
  },

  -- 🌲 Everforest
  {
    "sainnhe/everforest",
    lazy = true,
    priority = 1000,
  },

  -- 🦊 Nightfox (includes carbonfox)
  {
    "EdenEast/nightfox.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🌅 Kanagawa
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🤖 cyberdream
  {
    "scottmckendry/cyberdream.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🦾 cobalt
  {
    "wurli/cobalt.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🌃 TokyoNight
  {
    "folke/tokyonight.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🌹 Rose Pine
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    priority = 1000,
  },

  -- 🪵 Gruvbox
  {
    "ellisonleao/gruvbox.nvim",
    lazy = true,
    priority = 1000,
  },

  -- 🌈 Theme Loader + Randomizer
  {
    "nvim-lua/plenary.nvim", -- required for randomness
    lazy = false,
    priority = 999,
    config = function()
      local themes = {
        "nord",
        "onedark",
        "catppuccin",
        "everforest",
        "carbonfox", -- from Nightfox
        "kanagawa",
        "cyberdream",
        "cobalt",
        "tokyonight",
        "rose-pine",
        "gruvbox",
      }

      -- Used by <leader>tn
      math.randomseed(os.time())
      local use_theme = vim.cmd.colorscheme

      local function load_theme(name)
        if name == "nord" then
          use_theme("nord")
        elseif name == "onedark" then
          require("onedark").setup({ style = "darker" })
          require("onedark").load()
        elseif name == "catppuccin" then
          require("catppuccin").setup({ flavour = "mocha" })
          use_theme("catppuccin")
        elseif name == "everforest" then
          vim.g.everforest_background = "hard"
          vim.g.everforest_enable_italic = 1
          use_theme("everforest")
        elseif name == "carbonfox" then
          use_theme("carbonfox")
        elseif name == "kanagawa" then
          use_theme("kanagawa-wave")
        elseif name == "cyberdream" then
          use_theme("cyberdream")
        elseif name == "cobalt" then
          use_theme("cobalt")
        elseif name == "tokyonight" then
          require("tokyonight").setup({ style = "storm" })
          use_theme("tokyonight")
        elseif name == "rose-pine" then
          require("rose-pine").setup({ variant = "moon" })
          use_theme("rose-pine")
        elseif name == "gruvbox" then
          vim.g.gruvbox_contrast_dark = "hard"
          use_theme("gruvbox")
        end
      end

      -- Always start with Nord
      load_theme("nord")

      -- Register theme keymaps with which-key
      local wk = require("which-key")

      wk.add({
        { "<leader>t", group = "Theme" },
        {
          "<leader>tn",
          function()
            local new_theme = themes[math.random(#themes)]
            load_theme(new_theme)
            vim.notify("🎨 Switched to random theme: " .. new_theme)
          end,
          desc = "Random Theme",
        },
        { "<leader>tN", function() load_theme("nord") end, desc = "Nord" },
        { "<leader>to", function() load_theme("onedark") end, desc = "OneDark" },
        { "<leader>tc", function() load_theme("catppuccin") end, desc = "Catppuccin" },
        { "<leader>te", function() load_theme("everforest") end, desc = "Everforest" },
        { "<leader>tf", function() load_theme("carbonfox") end, desc = "Nightfox" },
        { "<leader>tk", function() load_theme("kanagawa") end, desc = "Kanagawa" },
        { "<leader>td", function() load_theme("cyberdream") end, desc = "Cyberdream" },
        { "<leader>tb", function() load_theme("cobalt") end, desc = "Cobalt" },
        { "<leader>tt", function() load_theme("tokyonight") end, desc = "TokyoNight" },
        { "<leader>tr", function() load_theme("rose-pine") end, desc = "Rose Pine" },
        { "<leader>tg", function() load_theme("gruvbox") end, desc = "Gruvbox" },
      })
    end,
  },
}

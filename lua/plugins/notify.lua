return 
      {
    "rcarriga/nvim-notify",
    lazy = false,
    priority = 1000,
    config = function()
      local notify = require("notify")
      notify.setup({
        stages = "fade_in_slide_out",
        timeout = 2000,
        background_colour = "#1e222a",
        render = "default",
        fps = 60,
        top_down = true,
      })
      vim.notify = notify
    end,
  }


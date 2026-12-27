-- visidata integration: open CSV/TSV/XLSX in visidata floating terminal via toggleterm
-- usage: <leader>vd on a .csv/.tsv/.xlsx buffer (or anywhere — uses current buffer's file)
-- auto: opening a csv/tsv/xlsx directly (<5MB) swaps to visidata view

return {
  -- dummy self-plugin so lazy accepts this as a valid spec; all real work is in config()
  { -- local dir-only spec: attach config without hijacking another plugin
    name = "visidata-integration",
    dir = vim.fn.stdpath("config") .. "/lua/plugins",
    config = function()
      local ok, Terminal = pcall(require, "toggleterm.terminal")
      if not ok then
        vim.notify("visidata.lua: toggleterm not loaded yet", vim.log.levels.WARN)
        return
      end

      local function open_visidata(filepath)
        filepath = filepath or vim.api.nvim_buf_get_name(0)
        if filepath == "" then
          vim.notify("No file in current buffer", vim.log.levels.WARN)
          return
        end
        local vd_term = Terminal.Terminal:new({
          cmd = "/mydata/pyenv/bin/vd " .. vim.fn.shellescape(filepath),
          direction = "float",
          float_opts = {
            border = "curved",
            width = function() return math.floor(vim.o.columns * 0.95) end,
            height = function() return math.floor(vim.o.lines * 0.92) end,
          },
          close_on_exit = true,
          hidden = true,
          on_exit = function()
            vim.cmd("checktime")
          end,
        })
        vd_term:toggle()
      end

      vim.keymap.set("n", "<leader>vd", function() open_visidata() end, { desc = "Open in VisiData" })

      vim.api.nvim_create_autocmd({ "BufReadPost" }, {
        pattern = { "*.csv", "*.tsv", "*.xlsx" },
        callback = function(ev)
          local stat = vim.loop.fs_stat(ev.file)
          if stat and stat.size < 5 * 1024 * 1024 then
            vim.schedule(function() open_visidata(ev.file) end)
          end
        end,
        desc = "Auto-open VisiData for csv/tsv/xlsx files",
      })

      vim.filetype.add({
        extension = { csv = "csv", tsv = "tsv" },
      })
    end,
  },
}

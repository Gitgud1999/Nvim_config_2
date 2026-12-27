return {
  "akinsho/toggleterm.nvim",
  version = "*",
  lazy = false,
  config = function()
    require("toggleterm").setup({
      direction = "horizontal",
      size = 14,
      open_mapping = [[<A-t>]],
      insert_mappings = true, -- Alt+t works while typing inside the terminal
      terminal_mappings = true,
      start_in_insert = true,
      hide_numbers = true,
      shade_terminals = true,
      persist_size = true,
      close_on_exit = true,
      shell = vim.o.shell,
    })

    -- numbered terminals: Alt+1/2/3 toggles terminal 1/2/3
    for i = 1, 3 do
      vim.keymap.set({ "n", "t" }, "<A-" .. i .. ">", "<Cmd>" .. i .. "ToggleTerm<CR>",
        { desc = "Toggle terminal " .. i })
    end

    -- extras under <leader>T (themes own <leader>t, so this stays clear)
    vim.keymap.set("n", "<leader>TT", ":ToggleTerm<CR>", { desc = "Toggle (split)" })
    vim.keymap.set("n", "<leader>Tv", ":ToggleTerm direction=vertical size=60<CR>", { desc = "Vertical split" })
    vim.keymap.set("n", "<leader>Tf", ":ToggleTerm direction=float<CR>", { desc = "Float" })

    -- terminal-mode ergonomics
    vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Terminal -> normal mode" })
    vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]])
    vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]])
    vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]])
    vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]])
  end,
}

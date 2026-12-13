local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { { src = gh 'folke/snacks.nvim', name = 'snacks' } }

require('snacks').setup {
  picker = { enabled = true },
}

vim.keymap.set('n', '<leader>su', function() Snacks.picker.undo() end, { desc = 'Undo History' })
vim.keymap.set('n', '<leader>z', function() Snacks.zen() end, { desc = 'Toggle Zen Mode' })
vim.keymap.set('n', '<c-/>', function() Snacks.terminal() end, { desc = 'Toggle Terminal' })

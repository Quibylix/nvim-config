vim.api.nvim_set_keymap('n', '<leader>df', '<cmd>lua vim.diagnostic.open_float(nil, { focus = false })<CR>',
  { noremap = true, silent = true })

vim.diagnostic.config({ jump = { float = true } })

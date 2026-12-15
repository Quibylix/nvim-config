vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'python', 'javascript', 'toml', 'lua', 'typescript', 'typescriptreact', 'html', 'css', 'json', 'yaml', 'c', 'cpp', 'rust', 'go', 'java', 'kotlin', 'php', 'ruby', 'swift', 'dart', 'elixir', 'haskell', 'perl', 'r', 'scala', 'shell' },
  callback = function() vim.treesitter.start() end,
})

vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.wo[0][0].foldmethod = 'expr'

vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

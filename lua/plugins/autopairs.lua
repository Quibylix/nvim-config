return {
  {
    "windwp/nvim-autopairs",
    opts = {}
  },
  {
    "windwp/nvim-ts-autotag",
    opts = {
      opts = {
        enable_rename = false,
        enable_close_on_slash = true,
      }
    }
  },
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    config = function()
      vim.api.nvim_set_keymap('n', '<leader>s', '<Plug>(nvim-surround-normal)', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('v', '<leader>s', '<Plug>(nvim-surround-visual)', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<leader>sd', '<Plug>(nvim-surround-delete)', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('n', '<leader>sc', '<Plug>(nvim-surround-change)', { noremap = true, silent = true })
    end,
  }
}

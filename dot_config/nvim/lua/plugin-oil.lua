return {
  'stevearc/oil.nvim',
  config = function(_, opts)
    require('oil').setup(opts)
    -- open during startup instead of VimEnter, so the empty buffer is never drawn
    if vim.fn.argc() == 0 and not vim.tbl_contains(vim.v.argv, '-') then require('oil').open() end
  end,
  keys = {
    { '<leader>o', '<cmd>Oil<CR>', desc = '[O]pen [O]il' },
  },
  opts = {
    default_file_explorer = true,
    view_options = {
      show_hidden = true,
    },
    confirmation = {
      border = 'rounded',
    },
  },
  dependencies = {
    {
      'nvim-mini/mini.icons',
      opts = {},
      config = function(_, opts)
        require('mini.icons').setup(opts)
        MiniIcons.mock_nvim_web_devicons()
      end,
    },
  },
  lazy = false,
}

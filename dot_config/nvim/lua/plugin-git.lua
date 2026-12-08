return {
  {
    'sindrets/diffview.nvim',
    cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory' },
    opts = {
      enhanced_diff_hl = true,
      default_args = {
        DiffviewOpen = { '--imply-local' },
      },
    },
  },
  {
    'folke/snacks.nvim',
    keys = {
      { '<leader>gg', function() Snacks.lazygit() end, desc = '[G]it Status (lazygit)' },
    },
  },
}

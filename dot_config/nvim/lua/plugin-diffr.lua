local dir = vim.fn.expand '~/projects/diffr.nvim'

return {
  {
    dir = dir,
    name = 'diffr.nvim',
    cond = vim.uv.fs_stat(dir) ~= nil,
    cmd = 'Diffr',
    keys = {
      { '<leader>gv', function() require('diffr').toggle() end, desc = '[G]it Diff [V]iew' },
      { '<leader>gV', function() require('diffr').open { mode = 'branch', ref = 'main' } end, desc = '[G]it Diff [V]iew since main' },
    },
    opts = {},
  },
}

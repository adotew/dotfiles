return {
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    event = 'VeryLazy',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      require('nvim-treesitter-textobjects').setup {
        select = { lookahead = true },
        move = { set_jumps = true },
      }

      local select = require 'nvim-treesitter-textobjects.select'
      local move = require 'nvim-treesitter-textobjects.move'
      local swap = require 'nvim-treesitter-textobjects.swap'

      local function map(modes, lhs, fn, query, desc)
        vim.keymap.set(modes, lhs, function() fn(query, 'textobjects') end, { desc = desc })
      end

      map({ 'x', 'o' }, 'af', select.select_textobject, '@function.outer', 'Around Function')
      map({ 'x', 'o' }, 'if', select.select_textobject, '@function.inner', 'Inside Function')
      map({ 'x', 'o' }, 'ac', select.select_textobject, '@class.outer', 'Around Class')
      map({ 'x', 'o' }, 'ic', select.select_textobject, '@class.inner', 'Inside Class')

      local nxo = { 'n', 'x', 'o' }
      map(nxo, ']m', move.goto_next_start, '@function.outer', 'Next Function Start')
      map(nxo, ']]', move.goto_next_start, '@class.outer', 'Next Class Start')
      map(nxo, ']M', move.goto_next_end, '@function.outer', 'Next Function End')
      map(nxo, '][', move.goto_next_end, '@class.outer', 'Next Class End')
      map(nxo, '[m', move.goto_previous_start, '@function.outer', 'Previous Function Start')
      map(nxo, '[[', move.goto_previous_start, '@class.outer', 'Previous Class Start')
      map(nxo, '[M', move.goto_previous_end, '@function.outer', 'Previous Function End')
      map(nxo, '[]', move.goto_previous_end, '@class.outer', 'Previous Class End')

      map('n', '<leader>pa', swap.swap_next, '@parameter.inner', '[P]arameter Swap Next')
      map('n', '<leader>pA', swap.swap_previous, '@parameter.inner', '[P]arameter Swap Previous')
    end,
  },
}

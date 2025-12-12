-- Advanced folding
return {
  'kevinhwang91/nvim-ufo',
  dependencies = 'kevinhwang91/promise-async',
  config = function()
    require('ufo').setup {
      provider_selector = function()
        return { 'treesitter', 'indent' }
      end,
    }

    vim.o.foldcolumn = '1' -- '0' is not bad
    vim.o.foldlevel = 99 -- using ufo provider need a large value, feel free to decrease the value
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true

    vim.keymap.set('n', 'zr', '<cmd>foldopen<CR>')
    vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
    vim.keymap.set('n', 'zm', '<cmd>foldclose<CR>')
    vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)
  end,
}

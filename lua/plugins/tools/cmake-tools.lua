-- CMake integration
-- CMake integration
return {
  'Civitasv/cmake-tools.nvim',
  dependencies = {
    'akinsho/toggleterm.nvim',
  },
  config = function()
    require('cmake-tools').setup {
      cmake_build_directory = 'build',
      cmake_executor = { -- For build and generate
        name = 'terminal',
        opts = {
          direction = 'float', -- 'vertical' | 'horizontal' | 'float'
          close_on_exit = true,
          auto_scroll = true,
          foucs = true,
          singleton = true,
        },
      },
      cmake_runner = { -- For run
        name = 'toggleterm',
        opts = {
          direction = 'float',
          close_on_exit = false,
          auto_scroll = true,
          singleton = true,
          start_insert = true,
          foucs = true,
        },
      },
    }

    vim.api.nvim_set_keymap('n', '<Leader>cg', ':CMakeGenerate<CR>', { noremap = true })
    vim.api.nvim_set_keymap('n', '<Leader>cb', ':CMakeBuild<CR>', { noremap = true })
    vim.api.nvim_set_keymap('n', '<Leader>cr', ':CMakeRun<CR>', { noremap = true })
    vim.api.nvim_set_keymap('n', '<Leader>ct', ':CMakeRunTest<CR>', { noremap = true })
    vim.api.nvim_set_keymap('n', '<Leader>cs', ':CMakeSelectLaunchTarget<CR>', { noremap = true })
  end,
}

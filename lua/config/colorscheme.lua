-- File where we'll store the last chosen colorscheme
local theme_file = vim.fn.stdpath 'config' .. '/last_colorscheme.txt'

-- Load last colorscheme on startup
local f = io.open(theme_file, 'r')
if f then
  local theme = f:read '*l'
  f:close()
  if theme and #theme > 0 then
    pcall(vim.cmd, 'colorscheme ' .. theme)
  end
end

-- Auto-save colorscheme whenever it changes
vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    local theme = vim.g.colors_name
    if theme then
      local file = io.open(theme_file, 'w')
      if file then
        file:write(theme)
        file:close()
      end
    end
  end,
})
